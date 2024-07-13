From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Sat, 13 Jul 2024 14:30:26 +0000
Message-ID: <295107.rc1676834746@nixpkgs.nixlore.dev>
In-Reply-To: <295107.patch.f3d063820018@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev> <295107.patch.f3d063820018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#discussion_r1676834746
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

```suggestion
  version = "0-release-673cc5c6";
```
Versions must start with a number: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md?plain=1#L350
