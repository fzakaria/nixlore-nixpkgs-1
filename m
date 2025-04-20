From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xf86-{input,video}-*: remove darwin exclusions
Date: Sun, 20 Apr 2025 14:59:55 +0000
Message-ID: <399650.c2817205483@nixpkgs.nixlore.dev>
In-Reply-To: <399650@nixpkgs.nixlore.dev>
References: <399650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399650#issuecomment-2817205483
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 399650`

---
### `x86_64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- xorg.xf86inputjoystick
- xorg.xf86inputmouse
- xorg.xf86videoglide
- xorg.xf86videonewport
- xorg.xf86videov4l
- xorg.xf86videowsfb

  :x: 4 packages failed to build:

- perl538Packages.OpenGL
- perl538Packages.OpenGL.devdoc
- perl540Packages.OpenGL
- perl540Packages.OpenGL.devdoc

  :white_check_mark: 10 packages built:

- xdummy
- xorg.xf86inputvoid
- xorg.xf86videodummy
- xorg.xf86videosuncg6
- xorg.xf86videosunffb
- xorg.xf86videosunleo
- xorg.xinit
- xorg.xorgserver
- xorg.xorgserver.dev
- xquartz

---
### `aarch64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- xorg.xf86inputjoystick
- xorg.xf86inputmouse
- xorg.xf86videoglide
- xorg.xf86videonewport
- xorg.xf86videov4l
- xorg.xf86videowsfb

  :x: 4 packages failed to build:

- perl538Packages.OpenGL
- perl538Packages.OpenGL.devdoc
- perl540Packages.OpenGL
- perl540Packages.OpenGL.devdoc

  :white_check_mark: 10 packages built:

- xdummy
- xorg.xf86inputvoid
- xorg.xf86videodummy
- xorg.xf86videosuncg6
- xorg.xf86videosunffb
- xorg.xf86videosunleo
- xorg.xinit
- xorg.xorgserver
- xorg.xorgserver.dev
- xquartz
