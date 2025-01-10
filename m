From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magento-cloud: init at 1.46.1
Date: Fri, 10 Jan 2025 09:30:19 +0000
Message-ID: <372239.rc1910075669@nixpkgs.nixlore.dev>
In-Reply-To: <372239.patch.e5aac1511b64@nixpkgs.nixlore.dev>
References: <372239@nixpkgs.nixlore.dev> <372239.patch.e5aac1511b64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372239#discussion_r1910075669
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magento-cloud/package.nix b/pkgs/by-name/ma/magento-cloud/package.nix
> @@ -0,0 +1,53 @@
> +{
> +  makeBinaryWrapper,
> +  stdenvNoCC,
> +  php,
> +  lib,
> +  fetchurl,
> +  testers,

```suggestion
  lib,
  stdenvNoCC,
  fetchurl,
  makeBinaryWrapper,
  php,
  testers,
```

Inputs should be sorted by order of apparition.
`lib` and `stdenv` should be at the very top.
