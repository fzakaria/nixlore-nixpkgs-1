From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cusparselt: init at 0.7.1
Date: Tue, 18 Mar 2025 07:46:26 +0000
Message-ID: <390863.rc2000395817@nixpkgs.nixlore.dev>
In-Reply-To: <390863.patch.4d308324196f@nixpkgs.nixlore.dev>
References: <390863@nixpkgs.nixlore.dev> <390863.patch.4d308324196f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390863#discussion_r2000395817
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
> @@ -25,6 +25,7 @@ let
>          "cuDNN EULA"
>          "cuTENSOR EULA"
>          "NVidia OptiX EULA"
> +        "cuSPARSELt EULA"

```suggestion
        "cuSPARSELt EULA"
        "cuTENSOR EULA"
        "NVidia OptiX EULA"
```
Ordering
