From: "docbobo" <docbobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igir: 2.11.0 -> 3.0.2, adding support for darwin
Date: Sun, 12 Jan 2025 19:29:50 +0000
Message-ID: <372184.rc1912521385@nixpkgs.nixlore.dev>
In-Reply-To: <372184.rc1912519708@nixpkgs.nixlore.dev>
References: <372184@nixpkgs.nixlore.dev> <372184.rc1912519708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372184#discussion_r1912521385
X-GitHub-Login: docbobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igir/package.nix b/pkgs/by-name/ig/igir/package.nix
> @@ -2,46 +2,87 @@
> [...]
> +  igir,
> +  nodejs,
>  }:
> -
>  buildNpmPackage rec {
>    pname = "igir";
> -  version = "2.11.0";
> +  version = "3.0.1";

While I agree that the risk is probably minimal, it's just that I don't understand the possible impact of the changes those additional dependency updates bring. And given that I just spent two days because the supposed release wasn't exactly what I had been expecting, I am a little burned on that end. 

Besides, I wasn't certain about the culture that nix has around those things and felt the patch might be on the safer side. If you'd rather want me to pick up ec6c1849fdbe418d9b08270a5c5c577b9de16779 as v3.0.1, that's also fine with me.

Just let me know.
