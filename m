From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.hfd-service: 0.2.2 -> 0.2.3
Date: Tue, 14 Jan 2025 14:48:14 +0000
Message-ID: <373496.r2549945378@nixpkgs.nixlore.dev>
In-Reply-To: <373496@nixpkgs.nixlore.dev>
References: <373496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373496#pullrequestreview-2549945378
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 373496`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- lomiri.hfd-service
- lomiri.lomiri
- lomiri.lomiri-session

---

Also ran `nixosTests.lomiri`, log looks good.
```
machine # [   37.947270] dbus-daemon[684]: [system] Activating via systemd: service name='com.lomiri.hfd' unit='hfd-service.service' requested by ':1.20' (uid=1000 pid=1134 comm="lomiri --mode=full-shell" label="kernel")
[...]
machine # [   37.978539] systemd[1]: Starting HFD system service...
[...]
machine # [   38.059778] hfd-service[1267]: Starting vibrator impl
machine # [   38.077794] hfd-service[1267]: [gbinder] ERROR: Can't open /dev/binder: No such file or directory
machine # [   38.079859] hfd-service[1267]: [gbinder] ERROR: Can't open /dev/hwbinder: No such file or directory
machine # [   38.081954] hfd-service[1267]: FF: Found 19 input devices
machine # [   38.086781] hfd-service[1267]: inputDeviceSupportsFF: ioctl() failed with errno = 25
machine # [   38.101419] hfd-service[1267]: inputDeviceSupportsFF: ioctl() failed with errno = 25
machine # [   38.109419] hfd-service[1267]: inputDeviceSupportsFF: ioctl() failed with errno = 25
machine # [   38.116404] hfd-service[1267]: inputDeviceSupportsFF: ioctl() failed with errno = 25
machine # [   38.122424] hfd-service[1267]: inputDeviceSupportsFF: ioctl() failed with errno = 25
machine # [   38.136594] hfd-service[1267]: Using dummy vibrator
machine # [   38.144725] hfd-service[1267]: [info] No device yaml config found!
machine # [   38.147578] hfd-service[1267]: Starting leds impl
machine # [   38.213234] hfd-service[1267]: [gbinder] ERROR: Can't open /dev/hwbinder: No such file or directory
machine # [   38.214688] hfd-service[1267]: got: input5
machine # [   38.216873] hfd-service[1267]: got:
machine # [   38.218852] hfd-service[1267]: got: capslock
machine # [   38.221200] hfd-service[1267]: got: input5
machine # [   38.221841] hfd-service[1267]: got:
machine # [   38.223585] hfd-service[1267]: got: numlock
machine # [   38.225491] hfd-service[1267]: got: input5
machine # [   38.227201] hfd-service[1267]: got:
machine # [   38.227789] hfd-service[1267]: got: scrolllock
machine # [   38.229409] hfd-service[1267]: got: input0
machine # [   38.230134] hfd-service[1267]: got:
machine # [   38.230728] hfd-service[1267]: got: capslock
machine # [   38.232224] hfd-service[1267]: got: input0
machine # [   38.232854] hfd-service[1267]: got:
machine # [   38.233976] hfd-service[1267]: got: numlock
machine # [   38.235285] hfd-service[1267]: got: input0
machine # [   38.235955] hfd-service[1267]: got:
machine # [   38.238411] hfd-service[1267]: got: scrolllock
machine # [   38.240439] hfd-service[1267]: Using dummy leds
machine # [   38.241719] hfd-service[1267]: done
machine # [   38.243233] dbus-daemon[684]: [system] Successfully activated service 'com.lomiri.hfd'
machine # [   38.246476] systemd[1]: Started HFD system service.
machine # [   38.247966] hfd-service[1267]: Started dbus conn
[on mouse click events:]
machine # [  183.366545] hfd-service[1267]: VibratorDummy on, duration: 10
```

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
