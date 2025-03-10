From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.audiotools: 3.1.1 -> 3.1.1-unstable-2020-07-29
Date: Mon, 10 Mar 2025 02:02:45 +0000
Message-ID: <386416.rc1986506729@nixpkgs.nixlore.dev>
In-Reply-To: <386416.rc1986428463@nixpkgs.nixlore.dev>
References: <386416@nixpkgs.nixlore.dev> <386416.rc1986428463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386416#discussion_r1986506729
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/audiotools/default.nix b/pkgs/development/python-modules/audiotools/default.nix
> @@ -7,26 +7,56 @@
> [...]
> -
> -  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> -    AudioToolbox
> -    AudioUnit
> -    CoreServices
> +  build-system = [
> +    setuptools
> +    pkg-config

Fixed
