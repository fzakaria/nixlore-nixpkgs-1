From: "albertilagan" <albertilagan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdall-proxy: 0.15.5 -> 0.15.7
Date: Sat, 01 Mar 2025 14:05:14 +0000
Message-ID: <386100.rc1976426242@nixpkgs.nixlore.dev>
In-Reply-To: <386100.rc1976425680@nixpkgs.nixlore.dev>
References: <386100@nixpkgs.nixlore.dev> <386100.rc1976425680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386100#discussion_r1976426242
X-GitHub-Login: albertilagan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heimdall-proxy/package.nix b/pkgs/by-name/he/heimdall-proxy/package.nix
> @@ -2,11 +2,13 @@
> [...]
>    buildGoModule,
>    lib,
> +  go_1_24,
>  }:
>  let
> -  version = "0.15.5";
> +  version = "0.15.7";
> +  customBuildGoModule = buildGoModule.override { go = go_1_24; };

This is fixed, replaced it with `buildGo124Module`
