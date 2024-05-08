From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ydotool: refactor ; nixos/ydotool: init module & nixosTest
Date: Wed, 08 May 2024 20:39:46 +0000
Message-ID: <303745.c2101392555@nixpkgs.nixlore.dev>
In-Reply-To: <303745@nixpkgs.nixlore.dev>
References: <303745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303745#issuecomment-2101392555
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem!

> I didn't want to build miriway (which apparently is not in the binary cache even tho I always rebase my PRs to `nixos-unstable` instead of `master`)

A major dependency of it is currently broken by staging fallout: https://github.com/NixOS/nixpkgs/pull/310091

> I changed the wayland test to use cage

A kiosk-like compositor like cage seems like a better fit anyway, so it's fine.
