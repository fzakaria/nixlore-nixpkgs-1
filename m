From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/nixpkgs/read-only:_fix_cross=E2=80=90comp?= =?utf-8?q?ilation?=
Date: Fri, 13 Jun 2025 07:47:45 +0000
Message-ID: <416276.c2969424360@nixpkgs.nixlore.dev>
In-Reply-To: <416276@nixpkgs.nixlore.dev>
References: <416276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416276#issuecomment-2969424360
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this the right place?
Does a cross user ever want to use the non-spliced package set?
I'm not much of a cross user (things tend to work fine when I do use it) but I'm unaware of any reason to regard the non-spliced set as anything but internal.

I *think* we could do this in `pkgs/top-level/default.nix` instead (or `staging.nix` or `booter.nix`).
Now that's not a blocker necessarily, but if we don't do that, we might be playing a slow game of whack a mole that we could just finish today.
