From: "stupidcomputer" <stupidcomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neocities: remove package duplication
Date: Wed, 31 Jul 2024 18:39:26 +0000
Message-ID: <330960.rc1698950042@nixpkgs.nixlore.dev>
In-Reply-To: <330960.rc1698425555@nixpkgs.nixlore.dev>
References: <330960@nixpkgs.nixlore.dev> <330960.rc1698425555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330960#discussion_r1698950042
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
> +    description = "Neocities Gem - A CLI and library for using the Neocities web site API";

I've revised it to read "cli and library for interacting with the Neocities API" -- is this okay?
