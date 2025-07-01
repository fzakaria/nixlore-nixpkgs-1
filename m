From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/corteza: init, nixosTests.corteza: init
Date: Tue, 01 Jul 2025 11:16:47 +0000
Message-ID: <420428.rc2177305083@nixpkgs.nixlore.dev>
In-Reply-To: <420428.patch.354d9d798638@nixpkgs.nixlore.dev>
References: <420428@nixpkgs.nixlore.dev> <420428.patch.354d9d798638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420428#discussion_r2177305083
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/corteza.nix b/nixos/tests/corteza.nix
> @@ -0,0 +1,23 @@
> +{ lib, ... }:
> +let
> +  port = 8080;
> +in
> +{
> +  name = "corteza";
> +  meta.maintainers = with lib.maintainers; [ prince213 ];

Maybe add the NGI maintainers here and in the module, so all of us get pinged in case something breaks.
