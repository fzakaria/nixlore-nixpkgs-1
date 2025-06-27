From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] euphonica: init at 0.94.1-alpha
Date: Fri, 27 Jun 2025 02:59:15 +0000
Message-ID: <420363.rc2170618782@nixpkgs.nixlore.dev>
In-Reply-To: <420363.rc2170181964@nixpkgs.nixlore.dev>
References: <420363@nixpkgs.nixlore.dev> <420363.rc2170181964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420363#discussion_r2170618782
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/euphonica/package.nix b/pkgs/by-name/eu/euphonica/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  pipewire,
> +  sqlite,
> +  desktop-file-utils,
> +  libxml2,
> +  darwin,
> +}:
> +
> +stdenv.mkDerivation rec {

Done I think ;)
