From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafill: init at 2.1.0; libzeep, date, mrc: init
Date: Wed, 21 Aug 2024 01:04:23 +0000
Message-ID: <328849.rc1724150136@nixpkgs.nixlore.dev>
In-Reply-To: <328849.patch.d2affad8b9f8@nixpkgs.nixlore.dev>
References: <328849@nixpkgs.nixlore.dev> <328849.patch.d2affad8b9f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328849#discussion_r1724150136
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mrc/package.nix b/pkgs/by-name/mr/mrc/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "mrc";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-8uYoQ7VF9mUSYVXcpmmwAn0PAEn1+Es2k7h7Hlg6+Y4=";
> +  };
> +
> +  prePatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "1.2.4 QUIET" ""

Same as last two comments
