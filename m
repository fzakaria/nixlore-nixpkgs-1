From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.10.2 -> 1.11.0
Date: Mon, 24 Mar 2025 04:44:32 +0000
Message-ID: <391784.rc2009449116@nixpkgs.nixlore.dev>
In-Reply-To: <391784.rc2009004644@nixpkgs.nixlore.dev>
References: <391784@nixpkgs.nixlore.dev> <391784.rc2009004644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391784#discussion_r2009449116
X-GitHub-Login: henrirosten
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

Fixed in https://github.com/NixOS/nixpkgs/commit/683c04aca52dd2bd34e17f47616d4604ed36ddaf
