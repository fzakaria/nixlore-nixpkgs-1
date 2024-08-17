From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.speechrecognition: add optional dependencies and devendor dependencies
Date: Sat, 17 Aug 2024 13:12:07 +0000
Message-ID: <334707.rc1720775153@nixpkgs.nixlore.dev>
In-Reply-To: <334707.patch.adc035773270@nixpkgs.nixlore.dev>
References: <334707@nixpkgs.nixlore.dev> <334707.patch.adc035773270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334707#discussion_r1720775153
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pocketsphinx/default.nix b/pkgs/development/python-modules/pocketsphinx/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  buildInputs = [ pocketsphinx ];
> +
> +  build-system = [
> +    cmake
> +    cython
> +    ninja
> +    pathspec
> +    scikit-build

```suggestion
```
I don't think we need `scikit-build` because we have `scikit-build-core`.
