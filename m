From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amber-lang: 0.3.3-alpha -> 0.3.5-alpha, `passthru.updateScript`
Date: Sun, 08 Sep 2024 15:25:54 +0000
Message-ID: <340439.rc1749268153@nixpkgs.nixlore.dev>
In-Reply-To: <340439.rc1749231387@nixpkgs.nixlore.dev>
References: <340439@nixpkgs.nixlore.dev> <340439.rc1749231387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340439#discussion_r1749268153
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amber-lang/package.nix b/pkgs/by-name/am/amber-lang/package.nix
> @@ -7,20 +7,21 @@
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "amber-lang";
> -  version = "0.3.3-alpha";
> +  version = "0.3.5-alpha";
>  
>    src = fetchFromGitHub {
>      owner = "Ph0enixKM";
>      repo = "Amber";

Addressed :+1:
