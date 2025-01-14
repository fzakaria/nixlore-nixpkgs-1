From: "soanvig" <soanvig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: 0.1.17 -> 0.2.3
Date: Tue, 14 Jan 2025 15:31:56 +0000
Message-ID: <359621.rc1915053880@nixpkgs.nixlore.dev>
In-Reply-To: <359621.rc1915032198@nixpkgs.nixlore.dev>
References: <359621@nixpkgs.nixlore.dev> <359621.rc1915032198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359621#discussion_r1915053880
X-GitHub-Login: soanvig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
> @@ -54,16 +54,16 @@ let
> [...]
> +  version = "0.2.3";
>  
>    src = fetchFromGitHub {
>      owner = "raphamorim";
>      repo = "rio";
> -    rev = "v${version}";
> -    hash = "sha256-10E7tIuix0BGKFbADLhcReRC01FXV/dBivJjfSe/X/c=";
> +    rev = "v0.2.3";

@SuperSandro2000 ah, good spot. I also merged all commits into one without parens around name
