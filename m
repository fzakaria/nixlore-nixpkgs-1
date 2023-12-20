From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] decent-sampler: init at 1.9.4
Date: Wed, 20 Dec 2023 20:13:11 +0000
Message-ID: <275535.rc1433142058@nixpkgs.nixlore.dev>
In-Reply-To: <275535.patch.a01c16d07770@nixpkgs.nixlore.dev>
References: <275535@nixpkgs.nixlore.dev> <275535.patch.a01c16d07770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275535#discussion_r1433142058
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +      hash = "sha256-lTp/mukCwLNyeTcBT68eqa7aD0o11Bylbd93A5VCILU=";
> +    };
> +
> +    installPhase = ''
> +      runHook preInstall
> +      install -Dm755 DecentSampler $out/bin/decent-sampler
> +      runHook postInstall
> +    '';

```suggestion
    installPhase = ''
      runHook preInstall

      install -Dm755 DecentSampler $out/bin/decent-sampler

      runHook postInstall
    '';
```
small formatting thing
