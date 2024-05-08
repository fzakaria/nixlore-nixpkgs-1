From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nodePackages.pnpm: 8.15.5 -> 9.1.0
Date: Wed, 08 May 2024 17:58:54 +0000
Message-ID: <305026.rc1594431624@nixpkgs.nixlore.dev>
In-Reply-To: <305026.patch.cfef34658abb@nixpkgs.nixlore.dev>
References: <305026@nixpkgs.nixlore.dev> <305026.patch.cfef34658abb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305026#discussion_r1594431624
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiwitalk/package.nix b/pkgs/by-name/ki/kiwitalk/package.nix
> @@ -65,11 +66,11 @@ stdenv.mkDerivation rec {
> [...]
> -      i686-linux = "sha256-/Q7VZahYhLdKVFB25CanROYxD2etQOcRg+4bXZUMqTc=";
> -      x86_64-darwin = "sha256-9biFAbFD7Bva7KPKztgCvcaoX8E6AlJBKkjlDQdP6Zw=";
> -      aarch64-darwin = "sha256-to5Y0R9tm9b7jUQAK3eBylLhpu+w5oDd63FbBCBAvd8=";
> +      x86_64-linux = "sha256-wXpia1oXiXzGk+zpJzQq1Zee/LgZbGUaB70TGTfpZbQ=";
> +      aarch64-linux = "sha256-wmn0AiVpP6WwQcodlzCdj8O16536Sve/nzEGtLqlzlI=";
> +      i686-linux = lib.fakeHash;
> +      x86_64-darwin = lib.fakeHash;
> +      aarch64-darwin = lib.fakeHash;

```suggestion
      x86_64-darwin = "sha256-bXtfd41doSi9EV+7swlwqUl1N/aAL2fM4CBHStCP+lI=";
      aarch64-darwin = "sha256-VQg/2daHKSJpdN0KmtxcqExua6yfHaeK+srIJ12eXjA=";
```
