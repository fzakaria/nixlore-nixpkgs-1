From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fprintd: 1.94.2 -> 1.94.3, python312Packages.pypamtest 1.1.3 -> 1.1.5, fix build issues
Date: Tue, 09 Jul 2024 13:23:31 +0000
Message-ID: <325196.c2217735467@nixpkgs.nixlore.dev>
In-Reply-To: <325196@nixpkgs.nixlore.dev>
References: <325196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325196#issuecomment-2217735467
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the major update to python3.12 happens on master (and later on `unstable`). This was communicated by @mweinelt (hexa) on [discourse](https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574/53?u=gador)

The discussion about breaking changes was already [stirred up](https://discourse.nixos.org/t/can-we-please-stop-breaking-stuff-willy-nilly/48496) a couple of days ago.
TL/DR: We need to update and upstream usually lags behind, so we need to fix stuff along the way.

This is `unstable` after all.

These kind of major changes take a long time to build on hydra and it is clear we need to fix a lot, anyway.

> Doesn't it have to build the system and have it work BEFORE it yells out "known good" to all the users?

Only on stable (IMO)

> I am just going to keep my flake.lock from when the system worked 

I do the same. FWIW I keep a fork of nixpkgs and cherry-pick the fixes diretly to it ;-)
