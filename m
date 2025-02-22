From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fortio: init at 0.4
Date: Sat, 22 Feb 2025 23:44:38 +0000
Message-ID: <381189.rc1966626765@nixpkgs.nixlore.dev>
In-Reply-To: <381189.patch.ccb60b2b8d4f@nixpkgs.nixlore.dev>
References: <381189@nixpkgs.nixlore.dev> <381189.patch.ccb60b2b8d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381189#discussion_r1966626765
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fortio/default.nix b/pkgs/development/python-modules/fortio/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = pname;
> +    rev = "87c9b343abff88df9331423ba918e622b00cccfc";
> +    hash = "sha256-qI6wkgpzArfaazRbzv2IA6+1UU3QAF/GnCmJUiNDm0Y=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +  ];

should probably be `build-system`
