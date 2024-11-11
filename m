From: "Midar" <Midar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] objfw: fetch from the original fossil instance; 1.2 -> 1.2.1
Date: Mon, 11 Nov 2024 21:55:38 +0000
Message-ID: <355278.rc1837248973@nixpkgs.nixlore.dev>
In-Reply-To: <355278.patch.d8061ae7a3ad@nixpkgs.nixlore.dev>
References: <355278@nixpkgs.nixlore.dev> <355278.patch.d8061ae7a3ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355278#discussion_r1837248973
X-GitHub-Login: Midar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
> @@ -33,7 +32,7 @@ clangStdenv.mkDerivation (finalAttrs: {
>  
>    meta = {
>      description = "A portable framework for the Objective-C language";
> -    homepage = "https://github.com/ObjFW/ObjFW";
> +    homepage = "https://objfw.nil.im/home";

Without `/home`
