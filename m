From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Sun, 27 Oct 2024 22:28:12 +0000
Message-ID: <347222.c2440197937@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2440197937
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me around 50 minutes using a server with 2x14 cores (56 threads). I didn't get any obvious errors during building, but I am not unable to try it out (maybe tomorrow).

**EDIT** While running `zed` I get the following log output:
```log
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libEGL no display (t=23.5592) [GFX1-]: glxtest: libEGL no display
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libEGL no display (t=23.5592) |[1][GFX1-]: glxtest: No visuals found (t=23.5602) [GFX1-]: glxtest: No visuals found
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libEGL no display (t=23.5592) |[1][GFX1-]: glxtest: No visuals found (t=23.5602) |[2][GFX1-]: More than 1 GPU vendor detected via PCI, cannot deduce vendor (t=23.5602) [GFX1-]: More than 1 GPU vendor detected via PCI, cannot deduce vendor
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libEGL no display (t=23.5592) |[1][GFX1-]: glxtest: No visuals found (t=23.5602) |[2][GFX1-]: More than 1 GPU vendor detected via PCI, cannot deduce vendor (t=23.5602) |[3][GFX1-]: PCI candidate 0x10de/0x1b02 (t=23.5602) [GFX1-]: PCI candidate 0x10de/0x1b02
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libEGL no display (t=23.5592) |[1][GFX1-]: glxtest: No visuals found (t=23.5602) |[2][GFX1-]: More than 1 GPU vendor detected via PCI, cannot deduce vendor (t=23.5602) |[3][GFX1-]: PCI candidate 0x10de/0x1b02 (t=23.5602) |[4][GFX1-]: PCI candidate 0x10de/0x1b02 (t=23.5602) [GFX1-]: PCI candidate 0x10de/0x1b02
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libEGL no display (t=23.5592) |[1][GFX1-]: glxtest: No visuals found (t=23.5602) |[2][GFX1-]: More than 1 GPU vendor detected via PCI, cannot deduce vendor (t=23.5602) |[3][GFX1-]: PCI candidate 0x10de/0x1b02 (t=23.5602) |[4][GFX1-]: PCI candidate 0x10de/0x1b02 (t=23.5602) |[5][GFX1-]: PCI candidate 0x1a03/0x2000 (t=23.5602) [GFX1-]: PCI candidate 0x1a03/0x2000
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 347222`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- zen-browser
- zen-browser-unwrapped
