From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kleiner-brauhelfer-2: init at 2.6.2-unstable-2024-12-08
Date: Sun, 23 Mar 2025 19:32:26 +0000
Message-ID: <392432.rc2009207624@nixpkgs.nixlore.dev>
In-Reply-To: <392432.patch.d8505aac4d27@nixpkgs.nixlore.dev>
References: <392432@nixpkgs.nixlore.dev> <392432.patch.d8505aac4d27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392432#discussion_r2009207624
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/kleiner-brauhelfer-2/package.nix b/pkgs/by-name/kl/kleiner-brauhelfer-2/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +        x86_64-linux = {
> +          url = "https://github.com/kleiner-brauhelfer/kleiner-brauhelfer-2/releases/download/v${version}/kleiner-brauhelfer-2-x86_64.AppImage";
> +          hash = "sha256-PsIN7pg5vCrLlMD7Bm1HTmHK+RGyP10ifx842Kzy4H8=";
> +        };
> +      }
> +      .${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
https://github.com/NixOS/nixpkgs/issues/208242
