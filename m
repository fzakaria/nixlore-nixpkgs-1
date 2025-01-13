From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vfkit 0.6.0 on x86_64-darwin
Date: Mon, 13 Jan 2025 15:58:55 +0000
Message-ID: <373493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373493
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps to reproduce

The test fails.

I believe this started after https://github.com/NixOS/nixpkgs/pull/372672

This is used by podman

Steps to reproduce the behavior:

1. build *vfkit*

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/sr4ci4jbqdn1c4l4b7jv42ivmdvqi1r1-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./cmd/vfkit
# github.com/Code-Hex/vz/v3
In file included from _cgo_export.c:4:
In file included from socket.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/bootloader.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/clipboard.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_13.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/configuration.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/console.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_13.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/entropy.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/graphics.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_13.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/keyboard.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/memory_balloon.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/network.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/osversion.go:6:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/platform.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/pointing_device.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/serial_console.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/shared_directory.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/socket.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/storage.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_11.m:7:
In file included from ./virtualization_11.h:9:
./virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_12.m:7:
In file included from ./virtualization_12.h:7:
./virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_12_3.m:7:
In file included from ./virtualization_12_3.h:9:
./virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_13.m:7:
In file included from ./virtualization_13.h:9:
./virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_14.m:7:
In file included from ./virtualization_14.h:13:
./virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_15.m:4:
In file included from ./virtualization_15.h:10:
./virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_debug.m:8:
./virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_helper.m:7:
./virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_view.m:7:
In file included from ./virtualization_view.h:9:
./virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
buildPhase completed in 3 minutes 4 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
# github.com/Code-Hex/vz/v3
In file included from _cgo_export.c:4:
In file included from socket.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/audio.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/bootloader.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/clipboard.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_13.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/configuration.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/console.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_13.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/entropy.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/graphics.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_13.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/keyboard.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/memory_balloon.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/network.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/osversion.go:6:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/platform.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/pointing_device.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/serial_console.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/shared_directory.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/socket.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/storage.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization.go:6:
In file included from vendor/github.com/Code-Hex/vz/v3/virtualization_11.h:9:
vendor/github.com/Code-Hex/vz/v3/virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_11.m:7:
In file included from ./virtualization_11.h:9:
./virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_12.m:7:
In file included from ./virtualization_12.h:7:
./virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_12_3.m:7:
In file included from ./virtualization_12_3.h:9:
./virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_13.m:7:
In file included from ./virtualization_13.h:9:
./virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_14.m:7:
In file included from ./virtualization_14.h:13:
./virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_15.m:4:
In file included from ./virtualization_15.h:10:
./virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_debug.m:8:
./virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_helper.m:7:
./virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_view.m:7:
In file included from ./virtualization_view.h:9:
./virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
--- FAIL: TestStartIgnitionProvisionerServer (0.00s)
    main_test.go:37: 
        	Error Trace:	/private/tmp/nix-build-vfkit-0.6.0.drv-0/source/cmd/vfkit/main_test.go:37
        	Error:      	Received unexpected error:
        	            	Get "http://unix//virtiovsock": dial unix virtiovsock: connect: no such file or directory
        	Test:       	TestStartIgnitionProvisionerServer
FAIL
FAIL	github.com/crc-org/vfkit/cmd/vfkit	0.474s
FAIL
```
## Additional context

## Metadata

 - system: `"x86_64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.25.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/v0g0bxsd5gw6k0jz2855f8h7l1218925-source`

## Notify maintainers

@phaer @sarcasticadmin

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373493
