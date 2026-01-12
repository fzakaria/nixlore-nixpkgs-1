From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vintagestory: modernize
Date: Mon, 12 Jan 2026 06:20:15 +0000
Message-ID: <420002.c3737043354@nixpkgs.nixlore.dev>
In-Reply-To: <420002@nixpkgs.nixlore.dev>
References: <420002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420002#issuecomment-3737043354
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:NixOS/nixpkgs/refs/pull/420002/merge#vintagestory
[1/3/4 built, 263 copied (1028.8/1029.8 MiB), 246.1 MiB DL] building vintagestor12.1.2026 14:03:58 [Client Notification] Client logger started.
12.1.2026 14:03:58 [Client Notification] Game Version: v1.21.6 (Stable)
Could not start dynamically linked executable: /nix/store/asyk6s9c25c28v5wic9aa7l33gvrzyjx-vintagestory-1.21.6/share/vintagestory/VSCrashReporter
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
Game Version: v1.21.6 (Stable)
1/12/2026 2:03:59 PM: Critical error occurred
Loaded Mods: 
OpenTK.Windowing.GraphicsLibraryFramework.GLFWException: X11: Failed to load Xlib (this is thrown from OpenTKs default GLFW error handler, if you find this exception inconvenient set your own error callback using GLFWProvider.SetErrorCallback)
   at OpenTK.Windowing.Desktop.GLFWProvider.DefaultErrorCallback(ErrorCode errorCode, String description)
Crash written to file at "/home/shamrock/.config/VintagestoryData/Logs/client-crash.log"

Unhandled exception. OpenTK.Windowing.GraphicsLibraryFramework.GLFWException: X11: Failed to load Xlib (this is thrown from OpenTKs default GLFW error handler, if you find this exception inconvenient set your own error callback using GLFWProvider.SetErrorCallback)
   at OpenTK.Windowing.Desktop.GLFWProvider.DefaultErrorCallback(ErrorCode errorCode, String description)
Aborted (core dumped)
```
