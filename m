From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unl0kr: 2.0.0 -> 3.2.0
Date: Wed, 12 Jun 2024 05:02:51 +0000
Message-ID: <319126.c2162110699@nixpkgs.nixlore.dev>
In-Reply-To: <319126@nixpkgs.nixlore.dev>
References: <319126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319126#issuecomment-2162110699
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran the test (`nix-build -A nixosTests.systemd-initrd-luks-unl0kr`) locally and it hangs here.

```log

machine # [    1.924147] usbhid: USB HID core driver
machine # [    1.940566] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2
machine # [    1.942567] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0
machine # [    2.379492] unl0kr-ask-password-start[116]: libinput error: /nix/store/279k8iw3mb4hdsqxsw22xdym4ayh03ss-libinput-1.25.0/share/libinput: failed to find data files
machine # [    2.380733] unl0kr-ask-password-start[116]: libinput error: Failed to load the device quirks from /nix/store/279k8iw3mb4hdsqxsw22xdym4ayh03ss-libinput-1.25.0/share/libinput and /etc/libinput/local-overrides.quirks. This will negatively affect device behavior. See https://wayland.freedesktop.org/libinput/doc/1.25.0/device-quirks.html for details.

```
