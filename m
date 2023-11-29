From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenly-cli: init at 0.2.3
Date: Wed, 29 Nov 2023 01:32:48 +0000
Message-ID: <270678.rc1408608661@nixpkgs.nixlore.dev>
In-Reply-To: <270678.patch.9c4dd01dea63@nixpkgs.nixlore.dev>
References: <270678@nixpkgs.nixlore.dev> <270678.patch.9c4dd01dea63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270678#discussion_r1408608661
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/screenly-cli/package.nix b/pkgs/by-name/sc/screenly-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "screenly";
> +    repo = "cli";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-rQK1EYb1xYtcxq0Oj4eY9PCFMoaYinr42W8NkG36ps0=";
> +  };
> +
> +  cargoPatches = [
> +    ./add-cargo-lock.patch

Can we use `fetchpatch` with https://github.com/Screenly/cli/commit/898bd2e5e3a9653e3c3dde17e951469885734c40?
