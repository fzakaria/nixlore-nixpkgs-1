From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Fri, 16 Aug 2024 21:36:08 +0000
Message-ID: <295107.rc1720375439@nixpkgs.nixlore.dev>
In-Reply-To: <295107.rc1676834746@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev> <295107.rc1676834746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#discussion_r1720375439
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basalt-monado/package.nix b/pkgs/by-name/ba/basalt-monado/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +  pkg-config,
> +  sophus,
> +  tbb,
> +  nix-update-script
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "basalt-monado";
> +  version = "release-673cc5c6";

Because:

a) Versions must start with a digit
b) This is not an "unstable" version; this is actually a release: https://gitlab.freedesktop.org/mateosss/basalt/-/releases
c) The name of the git tag is `release-673cc5c6`.
