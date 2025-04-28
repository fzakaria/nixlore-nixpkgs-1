From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Nixpkgs entrypoint lib, `<flake>.lib.nixpkgs.configure`, `(import <nixpkgs>).configure`
Date: Mon, 28 Apr 2025 06:41:04 +0000
Message-ID: <402298.rc2062982204@nixpkgs.nixlore.dev>
In-Reply-To: <402298.rc2062659919@nixpkgs.nixlore.dev>
References: <402298@nixpkgs.nixlore.dev> <402298.rc2062659919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402298#discussion_r2062982204
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/abs/default.nix b/pkgs/abs/default.nix

> Then only significant exception is that `pkgs/` isn't inside of `nixpkgs/` for historical reasons and convenience.

Maybe that's not too bad anyway - because in a way `pkgs` are used for both "nixpkgs" **and** "NixOS". Somebody running NixOS doesn't really need to know about the difference? Those packages are available via `{ pkgs, ... }`, so they live in `pkgs/` - cool.

(Not sure whether I convinced myself with that, though ... :D)
