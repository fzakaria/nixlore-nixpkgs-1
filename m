From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: unpin apple-sdk
Date: Fri, 03 Jan 2025 01:18:39 +0000
Message-ID: <370231.rc1901405379@nixpkgs.nixlore.dev>
In-Reply-To: <370231.patch.acf374ec33bd@nixpkgs.nixlore.dev>
References: <370231@nixpkgs.nixlore.dev> <370231.patch.acf374ec33bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370231#discussion_r1901405379
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
> @@ -67,11 +62,11 @@ rustPlatform.buildRustPackage rec {
>      "--skip=build_aliases"
>    ];
>  
> -  meta = with lib; {
> +  meta = {

This totally doesn't matter and is kinda unnecessary.
