From: "LechTheMitch" <LechTheMitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Brave browser doesn't launch on with ozone-platform-hint=wayland
Date: Tue, 26 Nov 2024 00:01:02 +0000
Message-ID: <359159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359159
X-GitHub-Login: LechTheMitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Brave no longer launches using the wayland backend using nix-unstable on non-nixOS
Doesn't happen when using the version on nix-24.05 or when using x11

## Additional context
It says there is a QT error I am running KDE on all my systems if this information helps

`qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vkkhrdisplay, vnc, xcb.

[1126/013821.037662:ERROR:process_memory_range.cc(75)] read out of range
/nix/store/px32bmkz9dbljjib1bv3bdr4jncwbb8z-brave-1.71.123/bin/.brave-wrapped: line 39: 1060065 Aborted                 (core dumped) "$HERE/brave" "$@"`

PS:
I am not on nixOS

## Notify maintainers
@uskudnik

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359159
