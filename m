From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpufetch: init at 0.25
Date: Mon, 23 Dec 2024 03:03:51 +0000
Message-ID: <366983.rc1895188670@nixpkgs.nixlore.dev>
In-Reply-To: <366983.patch.24543ec1cd46@nixpkgs.nixlore.dev>
References: <366983@nixpkgs.nixlore.dev> <366983.patch.24543ec1cd46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366983#discussion_r1895188670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpufetch/package.nix b/pkgs/by-name/gp/gpufetch/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +      cudaPackages.cuda_cudart
> +      cudaPackages.cuda_nvml_dev
> +    ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    installManPage ${finalAttrs.src}/gpufetch.1

```suggestion
    installManPage ./gpufetch.1
```
