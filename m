From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vfkit 0.6.0 on x86_64-darwin
Date: Mon, 13 Jan 2025 17:12:22 +0000
Message-ID: <373493.c2587705057@nixpkgs.nixlore.dev>
In-Reply-To: <373493@nixpkgs.nixlore.dev>
References: <373493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373493#issuecomment-2587705057
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

log
<pre>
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
buildPhase completed in 1 minutes 52 seconds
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
ok  	github.com/crc-org/vfkit/cmd/vfkit	1.699s
checkPhase completed in 1 minutes 27 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-vfkit-0.6.0.drv-0/ in /nix/store/c4xy4223wa5f74fxgdfks9rs0j7jsvf2-vfkit-0.6.0...
patching script interpreter paths in /nix/store/c4xy4223wa5f74fxgdfks9rs0j7jsvf2-vfkit-0.6.0
stripping (with command strip and flags -S) in  /nix/store/c4xy4223wa5f74fxgdfks9rs0j7jsvf2-vfkit-0.6.0/bin

</pre>
