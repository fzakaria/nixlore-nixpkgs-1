From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage_2: init at 2.0.0, move tests to runTest
Date: Wed, 18 Jun 2025 19:07:14 +0000
Message-ID: <417549.rc2155301142@nixpkgs.nixlore.dev>
In-Reply-To: <417549.rc2155194591@nixpkgs.nixlore.dev>
References: <417549@nixpkgs.nixlore.dev> <417549.rc2155194591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417549#discussion_r2155301142
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/garage/basic.nix b/nixos/tests/garage/basic.nix
> @@ -1,106 +1,40 @@
> -args@{ mkNode, ver, ... }:
> -(import ../make-test-python.nix (
> -  { pkgs, ... }:
> -  {
> -    name = "garage-basic";
> -    meta = {
> -      maintainers = with pkgs.lib.maintainers; [ raitobezarius ];

I would suspect it's a cleanup after #312989 / https://github.com/NixOS/nixpkgs/commit/2759c33ca322e7f0de302157feb941dab416a7e1
