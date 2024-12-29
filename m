From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpufetch: init at 0.25
Date: Sun, 29 Dec 2024 09:19:45 +0000
Message-ID: <366983.rc1899093586@nixpkgs.nixlore.dev>
In-Reply-To: <366983.patch.24543ec1cd46@nixpkgs.nixlore.dev>
References: <366983@nixpkgs.nixlore.dev> <366983.patch.24543ec1cd46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366983#discussion_r1899093586
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpufetch/package.nix b/pkgs/by-name/gp/gpufetch/package.nix
> @@ -0,0 +1,75 @@
> +{
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  cmake,
> +  config,
> +  pciutils,
> +  enableCuda ? config.cudaSupport,

```suggestion
  cudaSupport ? config.cudaSupport,
```
I think that this is more conventional.
