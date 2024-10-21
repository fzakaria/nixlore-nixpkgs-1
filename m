From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.5.2 -> 1.6.0
Date: Mon, 21 Oct 2024 14:53:42 +0000
Message-ID: <350256.rc1808984027@nixpkgs.nixlore.dev>
In-Reply-To: <350256.patch.52dc9272a140@nixpkgs.nixlore.dev>
References: <350256@nixpkgs.nixlore.dev> <350256.patch.52dc9272a140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350256#discussion_r1808984027
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -74,24 +73,6 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -      name = "tests-skip-framework-recasting-if-CMake-unavailable.patch";
> -      url = "https://github.com/mesonbuild/meson/commit/8a8a3a0578fd8d5a8720a7a706f6f3b99e857f9c.patch";
> -      hash = "sha256-XkwNQ5eg/fVekhsFg/V2/S2LbIVGz3H0wsSFlUT3ZZE=";
> -    })
> -
> -    # Fix extraframework lookup on case-sensitive APFS.
> -    # https://github.com/mesonbuild/meson/pull/13038
> -    ./007-case-sensitive-fs.patch

Dangling file left over.
