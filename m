From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labwc: 0.7.4 -> 0.8.0
Date: Tue, 20 Aug 2024 05:59:29 +0000
Message-ID: <335960.rc1722729875@nixpkgs.nixlore.dev>
In-Reply-To: <335960.patch.cf6b1924146e@nixpkgs.nixlore.dev>
References: <335960@nixpkgs.nixlore.dev> <335960.patch.cf6b1924146e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335960#discussion_r1722729875
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labwc/package.nix b/pkgs/by-name/la/labwc/package.nix
> @@ -77,7 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      homepage = "https://github.com/labwc/labwc";
>      description = "Wayland stacking compositor, inspired by Openbox";
> -    changelog = "https://github.com/labwc/labwc/blob/${finalAttrs.src.rev}/NEWS.md";

why do we need to remove changelog?
