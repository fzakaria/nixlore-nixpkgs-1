From: "aware70" <aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercell-wx: init at 0.4.8
Date: Thu, 26 Dec 2024 17:26:37 +0000
Message-ID: <316266.rc1898031551@nixpkgs.nixlore.dev>
In-Reply-To: <316266.rc1896503672@nixpkgs.nixlore.dev>
References: <316266@nixpkgs.nixlore.dev> <316266.rc1896503672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316266#discussion_r1898031551
X-GitHub-Login: aware70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supercell-wx/package.nix b/pkgs/by-name/su/supercell-wx/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +  cmake,
> +  ninja,
> +  zlib,
> +  openssl,
> +  curl,
> +  glew,
> +  geos,
> +  boost185,

I've made the suggested change.
