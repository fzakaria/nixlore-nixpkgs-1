From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flif: init at 0.4; wuimg: init at 1.3
Date: Thu, 13 Nov 2025 11:19:48 +0000
Message-ID: <412656.rc2523072733@nixpkgs.nixlore.dev>
In-Reply-To: <412656.rc2521544303@nixpkgs.nixlore.dev>
References: <412656@nixpkgs.nixlore.dev> <412656.rc2521544303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412656#discussion_r2523072733
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flif/package.nix b/pkgs/by-name/fl/flif/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libpng ];
> +
> +  # Enable lto with parallel compilation
> +  env.CXXFLAGS = "-flto=auto";
> +
> +  postUnpack = ''

https://github.com/NixOS/nixpkgs/blob/2a1f3303bfc736cdb23bc593ff72079d82b5a589/doc/stdenv/stdenv.chapter.md?plain=1#L640
