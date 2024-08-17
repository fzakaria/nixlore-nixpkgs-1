From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.speechrecognition: add optional dependencies and devendor dependencies
Date: Sat, 17 Aug 2024 13:13:54 +0000
Message-ID: <334707.rc1720775329@nixpkgs.nixlore.dev>
In-Reply-To: <334707.patch.adc035773270@nixpkgs.nixlore.dev>
References: <334707@nixpkgs.nixlore.dev> <334707.patch.adc035773270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334707#discussion_r1720775329
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pocketsphinx/default.nix b/pkgs/development/python-modules/pocketsphinx/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  buildInputs = [ pocketsphinx ];
> +
> +  build-system = [
> +    cmake
> +    cython
> +    ninja
> +    pathspec

`pathspec` doesn't seem to be used, but is it necessary?
https://github.com/search?q=repo%3Acmusphinx%2Fpocketsphinx+pathspec&type=code
