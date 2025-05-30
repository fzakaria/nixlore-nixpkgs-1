From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {xorgproto,lndir,bcdtopcf,imake,sessreg}: refactor and move to pkgs/by-name from xorg namespace
Date: Fri, 30 May 2025 13:59:03 +0000
Message-ID: <402102.rc2115985943@nixpkgs.nixlore.dev>
In-Reply-To: <402102.patch.f97f76392fe9@nixpkgs.nixlore.dev>
References: <402102@nixpkgs.nixlore.dev> <402102.patch.f97f76392fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402102#discussion_r2115985943
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -702,6 +702,17 @@ lib.mapAttrs mkLicense (
>        fullName = "Historic Permission Notice and Disclaimer";
>      };
>  
> +    hpndDifferentDisclaimer = {
> +      fullName = "HPND with different disclaimer";

URL?
