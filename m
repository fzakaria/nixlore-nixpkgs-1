From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xevd: 0.4.1 -> 0.5.0
Date: Thu, 06 Jun 2024 14:07:27 +0000
Message-ID: <306584.rc1629624117@nixpkgs.nixlore.dev>
In-Reply-To: <306584.patch.0790af3209ea@nixpkgs.nixlore.dev>
References: <306584@nixpkgs.nixlore.dev> <306584.patch.0790af3209ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306584#discussion_r1629624117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xevd/package.nix b/pkgs/by-name/xe/xevd/package.nix
> @@ -9,28 +9,15 @@
> [...]
>      repo = "xevd";
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-+qC/BnP8o/kfl5ax+g1PohvXIJBL2gin/QZ9Gkvi0WU=";
> +    hash = "sha256-Dc2V77t+DrZo9252FAL0eczrmikrseU02ob2RLBdVvU=";
>    };
>  
> -  patches = [
> -    (fetchpatch2 {

Please remove the unused fetchpatch2 from inputs.
