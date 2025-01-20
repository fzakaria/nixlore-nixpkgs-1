From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgda: fix mysql
Date: Mon, 20 Jan 2025 00:43:44 +0000
Message-ID: <375044.rc1921675244@nixpkgs.nixlore.dev>
In-Reply-To: <375044.patch.3d7ef2f051da@nixpkgs.nixlore.dev>
References: <375044@nixpkgs.nixlore.dev> <375044.patch.3d7ef2f051da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375044#discussion_r1921675244
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgda/default.nix b/pkgs/development/libraries/libgda/default.nix
> @@ -29,20 +29,21 @@ stdenv.mkDerivation rec {
> [...]
>      })
>      (fetchpatch {
>        name = "CVE-2021-39359.patch";
>        url = "https://src.fedoraproject.org/rpms/libgda5/raw/72bb769f12e861e27e883dac5fab34f1ba4bd97e/f/bebdffb4de586fb43fd07ac549121f4b22f6812d.patch";
> -      sha256 = "sha256-hIKuY5NEqOzntdlLb541bA4xZU5ypTRmV1u765K6KbM=";
> +      hash = "sha256-hIKuY5NEqOzntdlLb541bA4xZU5ypTRmV1u765K6KbM=";
>      })
> +    ./0001-gcc14-fix.patch

```suggestion

    # Fix configure detection of features with c99.
    ./0001-gcc14-fix.patch
```
