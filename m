From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dbus-next: disable (flaky) tests, remove myself as maintainer
Date: Mon, 02 Dec 2024 11:23:15 +0000
Message-ID: <360361.c2511268828@nixpkgs.nixlore.dev>
In-Reply-To: <360361@nixpkgs.nixlore.dev>
References: <360361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360361#issuecomment-2511268828
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to fix all the failing dependents, of course:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 360361`

---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- joystickwake
- joystickwake.dist
- moonraker
- pass-secret-service
- pass-secret-service.dist
- python311Packages.bless
- python311Packages.bless.dist
- python311Packages.dbus-next
- python311Packages.dbus-next.dist
- python311Packages.qtile
- python311Packages.qtile-extras
- python311Packages.qtile-extras.dist
- python311Packages.qtile.dist
- python312Packages.bless
- python312Packages.bless.dist
- python312Packages.dbus-next
- python312Packages.dbus-next.dist
- python312Packages.qtile
- python312Packages.qtile-extras
- python312Packages.qtile-extras.dist
- python312Packages.qtile.dist
- sway-assign-cgroups
- thonny
- thonny.dist
