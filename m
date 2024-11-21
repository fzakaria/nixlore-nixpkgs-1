From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdesvn: init at 2.1
Date: Thu, 21 Nov 2024 13:10:30 +0000
Message-ID: <357893.rc1852035815@nixpkgs.nixlore.dev>
In-Reply-To: <357893.patch.c10dc1d3c07d@nixpkgs.nixlore.dev>
References: <357893@nixpkgs.nixlore.dev> <357893.patch.c10dc1d3c07d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357893#discussion_r1852035815
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kd/kdesvn/package.nix b/pkgs/by-name/kd/kdesvn/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  aprutil,
> +  subversion,
> +  subversionClient,
> +  libsForQt5,
> +  extra-cmake-modules,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

```suggestion
stdenv.mkDerivation {
```

Unused?
