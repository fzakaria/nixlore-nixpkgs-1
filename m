From: "stupidcomputer" <stupidcomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neocities: remove package duplication
Date: Wed, 31 Jul 2024 18:59:34 +0000
Message-ID: <330960.rc1698971400@nixpkgs.nixlore.dev>
In-Reply-To: <330960.rc1698967502@nixpkgs.nixlore.dev>
References: <330960@nixpkgs.nixlore.dev> <330960.rc1698967502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330960#discussion_r1698971400
X-GitHub-Login: stupidcomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neocities/package.nix b/pkgs/by-name/ne/neocities/package.nix
> @@ -10,10 +11,12 @@ bundlerApp {
>    passthru.updateScript = bundlerUpdateScript "neocities";
>  
>    meta = with lib; {
> -    description = "The Neocities CLI, written in Ruby";
> +    description = "cli and library for interacting with the Neocities API";

I've incorporated your suggestions, thanks!
