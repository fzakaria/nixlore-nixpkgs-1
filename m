From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: enable venus and DRM native context support
Date: Mon, 17 Mar 2025 19:39:30 +0000
Message-ID: <382283.rc1999492089@nixpkgs.nixlore.dev>
In-Reply-To: <382283.patch.d082fd731281@nixpkgs.nixlore.dev>
References: <382283@nixpkgs.nixlore.dev> <382283.patch.d082fd731281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382283#discussion_r1999492089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virglrenderer/package.nix b/pkgs/by-name/vi/virglrenderer/package.nix
> @@ -11,8 +11,12 @@
>    libX11,
>    libdrm,
>    libgbm,
> +  nativeContextSupport ? !stdenv.hostPlatform.isDarwin,

Are some of these Linux specific or could also work on BSD?
