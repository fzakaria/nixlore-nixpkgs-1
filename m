From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lurk: add aarch64-linux support
Date: Sat, 07 Dec 2024 22:54:46 +0000
Message-ID: <362757.rc1874576493@nixpkgs.nixlore.dev>
In-Reply-To: <362757.rc1874576247@nixpkgs.nixlore.dev>
References: <362757@nixpkgs.nixlore.dev> <362757.rc1874576247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362757#discussion_r1874576493
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lurk/package.nix b/pkgs/by-name/lu/lurk/package.nix
> @@ -22,16 +22,19 @@ rustPlatform.buildRustPackage rec {
>        --replace-fail '/usr/bin/ls' 'ls'
>    '';
>  
> -  meta = with lib; {
> +  meta = {
> +    changelog = "https://github.com/jakwai01/lurk/releases/tag/${src.rev}";

Yeah, just got notified of the eval failure, I'm surprised it wasn't using version before, thanks anyway!
