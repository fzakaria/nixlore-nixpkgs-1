From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] system76-power & system76-scheduler: pkgs.linuxPackages -> pkgs
Date: Thu, 17 Oct 2024 15:42:36 +0000
Message-ID: <342921.c2419897067@nixpkgs.nixlore.dev>
In-Reply-To: <342921@nixpkgs.nixlore.dev>
References: <342921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342921#issuecomment-2419897067
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> system76-power is failing to build, but that predates this change, so let's go ahead.

Is that connected to this?

```
building the system configuration...
error: builder for '/nix/store/6ang6g3hkygpymgz6kggl3bvamxvyh17-system76-power-1.1.23.drv' failed with exit code 101;
       last 10 log lines:
       > error: failed to get `sysfs-class` as a dependency of package `system76-power v1.1.23 (/build/source)`
       >
       > Caused by:
       >   failed to load source for dependency `sysfs-class`
       >
       > Caused by:
       >   Unable to update https://github.com/pop-os/sysfs-class#ab63e7f6
       >
       > Caused by:
       >   can't checkout from 'https://github.com/pop-os/sysfs-class': you are in the offline mode (--offline)
       For full logs, run 'nix log /nix/store/6ang6g3hkygpymgz6kggl3bvamxvyh17-system76-power-1.1.23.drv'.
error: 1 dependencies of derivation '/nix/store/3awmhvd9i523ayhclqmcs8dqkjx09bps-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/90scmy4mz557sa6f9j1zgyfbc29lylib-system-path.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-nvidia-x11-560.35.03-6.10.14.drv-1/build/NVIDIA-Linux-x86_64-560.35.03': Directory not empty
error: 1 dependencies of derivation '/nix/store/4dwfv5rmwcjl4mly2ca5w47qw822ydbd-unit-system76-power.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1rgbfk416ayb4jn3fa27amc0jl0bx360-nixos-system-garrus-24.11.20241014.a3c0b3b.drv' failed to build
``` 

or something else?
