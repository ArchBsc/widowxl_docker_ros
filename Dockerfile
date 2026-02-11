# Χρήση επίσημου ROS Noetic image με desktop tools
FROM osrf/ros:noetic-desktop-full

# Ρυθμίσεις για NVIDIA GPU (απαραίτητο για Rviz/Gazebo)
ENV NVIDIA_VISIBLE_DEVICES \
    ${NVIDIA_VISIBLE_DEVICES:-all}
ENV NVIDIA_DRIVER_CAPABILITIES \
    ${NVIDIA_DRIVER_CAPABILITIES:-all}

# Βασικά εργαλεία και Python dependencies
RUN apt-get update && apt-get install -y \
    python3-pip \
    python3-catkin-tools \
    python3-osrf-pycommon \
    git \
    nano \
    wget \
    bash-completion \
    # Εργαλεία για γραφικά
    libgl1-mesa-glx \
    libgl1-mesa-dri \
    # Πακέτα που εγκαταστήσαμε χειροκίνητα (Fix dependencies)
    ros-noetic-dynamixel-sdk \
    ros-noetic-moveit-visual-tools \
    ros-noetic-apriltag-ros \
    ros-noetic-joy \
    ros-noetic-ddynamic-reconfigure \
    ros-noetic-realsense2-camera \
    ros-noetic-realsense2-description \
    # Υπόλοιπα ROS πακέτα
    ros-noetic-moveit \
    ros-noetic-ros-control \
    ros-noetic-ros-controllers \
    ros-noetic-gazebo-ros-control \
    ros-noetic-joint-state-publisher-gui \
    ros-noetic-robot-state-publisher \
    ros-noetic-xacro \
    ros-noetic-rgbd-launch \
    && rm -rf /var/lib/apt/lists/*

# Εγκατάσταση βιβλιοθηκών Python
RUN pip3 install \
    modern_robotics \
    scipy \
    numpy \
    pyserial

# Δημιουργία του Catkin Workspace
WORKDIR /root/catkin_ws
RUN mkdir -p /root/catkin_ws/src

# Source το ROS στο .bashrc
RUN echo "source /opt/ros/noetic/setup.bash" >> /root/.bashrc
RUN echo "source /root/catkin_ws/devel/setup.bash" >> /root/.bashrc

# Entrypoint script
COPY ./entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]

CMD ["bash"]
