From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openinfraquote: init at 1.10.0
Date: Mon, 16 Jun 2025 13:24:51 +0000
Message-ID: <408563.rc2150005946@nixpkgs.nixlore.dev>
In-Reply-To: <408563.rc2148815902@nixpkgs.nixlore.dev>
References: <408563@nixpkgs.nixlore.dev> <408563.rc2148815902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408563#discussion_r2150005946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openinfraquote/package.nix b/pkgs/by-name/op/openinfraquote/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +        attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +      suffix = selectSystem {
> +        aarch64-linux = "linux-arm64";
> +        x86_64-darwin = "darwin-amd64";
> +        x86_64-linux = "linux-amd64";
> +      };
> +      hash = selectSystem {
> +        aarch64-linux = "sha256-u1SnjhyPP0Wj6P12Ns19K2yVIN+9Il5eYeXPOtXYHFc=";

```suggestion
        aarch64-linux = "sha256-cS9RPUQSmeoMFgclbg7GAMNuwtRiZlXLzo4v3onj1lU=";
```
