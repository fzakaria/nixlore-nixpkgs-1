From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.10.2 -> 1.11.0
Date: Sun, 23 Mar 2025 03:55:02 +0000
Message-ID: <391784.rc2009004644@nixpkgs.nixlore.dev>
In-Reply-To: <391784.patch.7115a2b73d4e@nixpkgs.nixlore.dev>
References: <391784@nixpkgs.nixlore.dev> <391784.patch.7115a2b73d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391784#discussion_r2009004644
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulnix/package.nix b/pkgs/by-name/vu/vulnix/package.nix
> @@ -8,20 +8,15 @@
> [...]
> +  version = "1.11.0";
>  
>    src = fetchFromGitHub {
>      owner = "nix-community";
>      repo = "vulnix";
> -    rev = "9abfc80da0b4135e982332e448a3969f3b28785b";
> -    hash = "sha256-gSgAGN7LlciW4uY3VS49CbZ9WuRUcduJ5V7JesA8OVo=";
> +    rev = "e1b563d70baf813dd73c570b22f83f284982a16b";

why not use the tag https://github.com/nix-community/vulnix/releases/tag/1.11.0?
