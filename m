From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipxe: correct licensing information
Date: Tue, 18 Mar 2025 13:22:43 +0000
Message-ID: <390934.rc2001039271@nixpkgs.nixlore.dev>
In-Reply-To: <390934.rc2000924351@nixpkgs.nixlore.dev>
References: <390934@nixpkgs.nixlore.dev> <390934.rc2000924351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390934#discussion_r2001039271
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
> @@ -144,7 +144,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      description = "Network boot firmware";
>      homepage = "https://ipxe.org/";
> -    license = lib.licenses.gpl2Only;
> +    license = with lib.licenses; [
> +      bsd2
> +      bsd3
> +      gpl2Only
> +      gpl2Plus # with UBDL exception.

Then, I'd suggest leaving few comment lines indicating which parts are licensed with which license.
