{ pkgs, ... }:
{
  # EPOMAKER Hack59：只放开 VIA 使用的 raw HID 接口（USB interface 01）
  services.udev.packages = [
    (pkgs.writeTextFile {
      name = "hack59-udev-rules";
      destination = "/etc/udev/rules.d/60-hack59.rules";
      text = ''
        SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="301e", ENV{HACK59_DEV}="1"
        SUBSYSTEM=="hidraw", ENV{HACK59_DEV}=="1", SUBSYSTEMS=="usb", KERNELS=="*:1.1", TAG+="uaccess"
      '';
    })
  ];
}
