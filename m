From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feat(uboot): add rock4cplus support
Date: Sat, 23 Mar 2024 19:42:25 +0000
Message-ID: <298347.rc1536682814@nixpkgs.nixlore.dev>
In-Reply-To: <298347.patch.1892e1361a22@nixpkgs.nixlore.dev>
References: <298347@nixpkgs.nixlore.dev> <298347.patch.1892e1361a22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298347#discussion_r1536682814
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28361,6 +28361,7 @@ with pkgs;
>      ubootSopine
>      ubootUtilite
>      ubootWandboard
> +    ubootRock4CPlus

Sorry for continuing to nitpick, but this should be moved alphabetically too.
