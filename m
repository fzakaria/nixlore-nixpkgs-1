From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sgdboop: init at 1.2.8
Date: Fri, 13 Sep 2024 20:38:59 +0000
Message-ID: <341468.rc1759475681@nixpkgs.nixlore.dev>
In-Reply-To: <341468@nixpkgs.nixlore.dev>
References: <341468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341468#discussion_r1759475681
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/im/package.nix b/pkgs/by-name/im/im/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  libGLU,
> +  fftw,
> +  fftwFloat,
> +  lua,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "im";

The same here, what about "imtoolkit"? See http://imtoolkit.sourceforge.net/
