From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: enable venus and DRM native context support
Date: Tue, 18 Mar 2025 17:19:53 +0000
Message-ID: <382283.rc2001568251@nixpkgs.nixlore.dev>
In-Reply-To: <382283.rc1999492089@nixpkgs.nixlore.dev>
References: <382283@nixpkgs.nixlore.dev> <382283.rc1999492089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382283#discussion_r2001568251
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virglrenderer/package.nix b/pkgs/by-name/vi/virglrenderer/package.nix
> @@ -11,8 +11,12 @@
>    libX11,
>    libdrm,
>    libgbm,
> +  nativeContextSupport ? !stdenv.hostPlatform.isDarwin,

Done, sorry for misunderstanding it first.
