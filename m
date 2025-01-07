From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suyu: init at 0.0.4
Date: Tue, 07 Jan 2025 10:14:14 +0000
Message-ID: <368117.rc1905222160@nixpkgs.nixlore.dev>
In-Reply-To: <368117.patch.f8289f040130@nixpkgs.nixlore.dev>
References: <368117@nixpkgs.nixlore.dev> <368117.patch.f8289f040130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368117#discussion_r1905222160
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suyu/package.nix b/pkgs/by-name/su/suyu/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +  lz4,
> +  unzip,
> +  nix-update-script,
> +  nlohmann_json,
> +  nv-codec-headers-12,
> +  pkg-config,
> +  qt6,
> +  stdenv,

```suggestion
  stdenv,
```
nit: `stdenv` should go at the very top, right after `lib`.

Also, I think that the recommended sorting strategy for the inputs is by order of apparition. Not a huge deal though.
