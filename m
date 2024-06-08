From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.circt: init at 1.61.0
Date: Sat, 08 Jun 2024 15:05:11 +0000
Message-ID: <281689.rc1632057942@nixpkgs.nixlore.dev>
In-Reply-To: <281689.patch.1eae569096a1@nixpkgs.nixlore.dev>
References: <281689@nixpkgs.nixlore.dev> <281689.patch.1eae569096a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281689#discussion_r1632057942
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/circt/default.nix b/pkgs/development/python-modules/circt/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +  ];
> +
> +  propagatedBuildInputs = [
> +    python-modules-cmake
> +    setuptools-scm

can this go in nativeBuildInputs?
