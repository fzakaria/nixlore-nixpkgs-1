From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: NixOS
Date: Fri, 09 May 2025 17:00:53 +0000
Message-ID: <405651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405651
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- nixpkgs/master

### Steps to reproduce

nixos-rebuild with nixpkgs/master

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/d2w61lv3bz15r319an37b2r2674arhp3-udev-rules.drv' failed with exit code 1;
       last 25 log lines:
       > Copying /nix/store/9fv2w93p5fykqpxj35v3jcxbq0rfp8nw-bluez-5.80/lib/udev/rules.d/97-hid2hci.rules to /nix/store/g9m9zm3zrn2yvw83zhfhilhrl1v0x178-udev-rules/97-hid2hci.rules
       > Adding rules for package /nix/store/9ddfcknn5463l9rx5xbnf0l310s48l8s-system-config-printer-1.5.18
       > Copying /nix/store/9ddfcknn5463l9rx5xbnf0l310s48l8s-system-config-printer-1.5.18/etc/udev/rules.d/70-printers.rules to /nix/store/g9m9zm3zrn2yvw83zhfhilhrl1v0x178-udev-rules/70-printers.rules
       > Adding rules for package /nix/store/n2w680igbcrnwq917wx4fangvwsn73im-pipewire-1.4.2
       > Copying /nix/store/n2w680igbcrnwq917wx4fangvwsn73im-pipewire-1.4.2/lib/udev/rules.d/90-pipewire-alsa.rules to /nix/store/g9m9zm3zrn2yvw83zhfhilhrl1v0x178-udev-rules/90-pipewire-alsa.rules
       > Adding rules for package /nix/store/4ca56ljbjyk77f6ld39ab9ywj4ddd7vz-usb-modeswitch-data-20191128
       > Copying /nix/store/4ca56ljbjyk77f6ld39ab9ywj4ddd7vz-usb-modeswitch-data-20191128/lib/udev/rules.d/40-usb_modeswitch.rules to /nix/store/g9m9zm3zrn2yvw83zhfhilhrl1v0x178-udev-rules/40-usb_modeswitch.rules
       > Adding rules for package /nix/store/m2rprphnansrns8z729cl2kfxfyz4y9d-iio-sensor-proxy-3.7
       > Copying /nix/store/m2rprphnansrns8z729cl2kfxfyz4y9d-iio-sensor-proxy-3.7/lib/udev/rules.d/80-iio-sensor-proxy.rules to /nix/store/g9m9zm3zrn2yvw83zhfhilhrl1v0x178-udev-rules/80-iio-sensor-proxy.rules
       > Checking that all programs called by relative paths in udev rules exist in /nix/store/6rrvwz3dpqpbd1f9z40wzahfcmxnx9gh-systemd-257.5/lib/udev... OK
       > Checking that all programs called by absolute paths in udev rules exist... OK
       > Verifying udev rules using udevadm verify...
       > /nix/store/g9m9zm3zrn2yvw83zhfhilhrl1v0x178-udev-rules/77-mm-huawei-net-port-types.rules:25 style: whitespace after comma is expected.
       > /nix/store/g9m9zm3zrn2yvw83zhfhilhrl1v0x178-udev-rules/77-mm-huawei-net-port-types.rules:26 style: whitespace after comma is expected.
       > /nix/store/g9m9zm3zrn2yvw83zhfhilhrl1v0x178-udev-rules/99-local.rules:1 style: stray trailing comma.
       > /nix/store/g9m9zm3zrn2yvw83zhfhilhrl1v0x178-udev-rules/99-local.rules:1 The line has no effect, ignoring.
       > /nix/store/g9m9zm3zrn2yvw83zhfhilhrl1v0x178-udev-rules/99-local.rules:2 Invalid key/value pair, ignoring.
       > /nix/store/g9m9zm3zrn2yvw83zhfhilhrl1v0x178-udev-rules/99-local.rules:6 style: stray trailing comma.
       > /nix/store/g9m9zm3zrn2yvw83zhfhilhrl1v0x178-udev-rules/99-local.rules:6 The line has no effect, ignoring.
       > /nix/store/g9m9zm3zrn2yvw83zhfhilhrl1v0x178-udev-rules/99-local.rules:7 Invalid key/value pair, ignoring.
       > /nix/store/g9m9zm3zrn2yvw83zhfhilhrl1v0x178-udev-rules/99-local.rules: udev rules check failed.
       >
       > 55 udev rules files have been checked.
       >   Success: 54
       >   Fail:    1
       For full logs, run:
         nix log /nix/store/d2w61lv3bz15r319an37b2r2674arhp3-udev-rules.drv
error: 1 dependencies of derivation '/nix/store/x5v2y345byy35sfkcifhx0gxgdwh7ab3-X-Restart-Triggers-systemd-udevd.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5a69h8jiv94pg98r99jzg22rr457iybv-unit-systemd-udevd.service.drv' failed to build
building '/nix/store/ks0l6aky0660ffq9hvr92q71c01aj4jg-X-Restart-Triggers-polkit.drv'...
building '/nix/store/qg6rxzyqrgb6pm1asbpi9z3qj69qp2kz-dbus-1.drv'...
building '/nix/store/id2r6xpbmjcb3g2awbqjp0s22m48fbag-unit-accounts-daemon.service.drv'...
building '/nix/store/yqlxj4b42ihvw74l6r68a1gw51x2dvsa-X-Restart-Triggers-dbus.drv'...
building '/nix/store/mx0fqirwqrx5ykrdf59li70cxl7l11vj-unit-polkit.service.drv'...
building '/nix/store/4bnwq3md7jgbs8sgingqydh8qsskqhl4-unit-dbus.service.drv'...
building '/nix/store/d11nr1vcnnr8q5wz54c5vd1c009drnn3-unit-dbus.service.drv'...
building '/nix/store/xd30zf9wnkzw5jb58imcm2dq5r2bwjsd-user-units.drv'...
error: 1 dependencies of derivation '/nix/store/fn19y7141vk2407r7kjd14w0jzb45wma-system-units.drv' failed to build
error: 2 dependencies of derivation '/nix/store/9dd7i4xdpy9q9rvmgbl4n4lcakbcxi6n-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lwak3611qcvm66qx7wp78sb4agf1hdri-nixos-system-a7-25.05.20250509.e0446aa.drv' failed to build
```

### Additional context

```
❯ cat /nix/store/9qdg8g6pd9cizhghjbnh0vyl0qip1hsf-udev-rules/99-local.rules
SUBSYSTEM=="net", ACTION=="add",
ATTR{address}=="74:56:3c:78:21:ad",  # MAC физического интерфейса
NAME="eth0"
SYMLINK+="enp14s0-physical"

SUBSYSTEM=="net", ACTION=="add",
ATTR{address}=="00:15:5d:01:02:00",  # MAC Hyper-V интерфейса
NAME="eth0"
SYMLINK+="hv-eth0-virtual"


KERNEL=="tun", TAG+="systemd"

ACTION=="add|change", KERNEL=="sd[a-z]*[0-9]*|mmcblk[0-9]*p[0-9]*|nvme[0-9]*n[0-9]*p[0-9]*", ENV{ID_FS_TYPE}=="zfs_member", ATTR{../queue/scheduler}="none"


# Needed for gpm.
SUBSYSTEM=="input", KERNEL=="mice", TAG+="systemd"

ENV{DEVNAME}!="", ENV{libsane_matched}=="yes", RUN+="/nix/store/5sk9bskrv2lkf70i55m1rm90c7zjh9p5-acl-2.3.2-bin/bin/setfacl -m g:scanner:rw $env{DEVNAME}"

SUBSYSTEM=="misc", KERNEL=="sgx_enclave",   SYMLINK+="sgx/enclave"
SUBSYSTEM=="misc", KERNEL=="sgx_provision", SYMLINK+="sgx/provision"
```

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.5, NixOS, 25.05 (Warbler), 25.05.20250509.7aa8435`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/1xyf10qsd5wgmcdc4ynvy90lypq9jxnq-source`

### Notify maintainers

@r-vdp @SuperSandro2000 @misuzu @LordGrimmauld @RossComputerGuy @leona-ya 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/405651
