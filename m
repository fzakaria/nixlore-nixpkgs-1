From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage_2: init at 2.0.0, move tests to runTest
Date: Wed, 18 Jun 2025 17:57:43 +0000
Message-ID: <417549.rc2155194591@nixpkgs.nixlore.dev>
In-Reply-To: <417549.patch.b9700f766a10@nixpkgs.nixlore.dev>
References: <417549@nixpkgs.nixlore.dev> <417549.patch.b9700f766a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417549#discussion_r2155194591
X-GitHub-Login: 0x4A6F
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

Why are we dropping `meta.maintainers`?
