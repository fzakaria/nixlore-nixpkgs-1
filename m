From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv/freebsd: revive
Date: Fri, 21 Jun 2024 06:58:44 +0000
Message-ID: <311795.rc1648502229@nixpkgs.nixlore.dev>
In-Reply-To: <311795.r2131922338@nixpkgs.nixlore.dev>
References: <311795@nixpkgs.nixlore.dev> <311795.r2131922338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311795#discussion_r1648502229
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/bootstrap-files.nix b/pkgs/stdenv/freebsd/bootstrap-files.nix
> @@ -0,0 +1,105 @@
> +{ system }:

Q: what is the command use to build the bootstrap files?

for linux can do `nix-build -A freshbootstrapTools.build` or  `nix-build pkgs/top-level/release.nix -A stdenvBootstrapTools.x86_64-unknown-linux-gnu.build`

the args probably need to be adjusted when comparing this with the darwin/make-bootstrap-tools.nix but i don't know the correct approach off hand.
