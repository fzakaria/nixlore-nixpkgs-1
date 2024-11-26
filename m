From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio_achievement_enabler_linux: init at 1.3
Date: Tue, 26 Nov 2024 18:06:11 +0000
Message-ID: <357431.rc1859026506@nixpkgs.nixlore.dev>
In-Reply-To: <357431.r2462353255@nixpkgs.nixlore.dev>
References: <357431@nixpkgs.nixlore.dev> <357431.r2462353255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357431#discussion_r1859026506
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factorio_achievement_enabler/package.nix b/pkgs/by-name/fa/factorio_achievement_enabler/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "UnlegitSenpaii";
> +    repo = "FAE_Linux";
> +    rev = "v${version}";
> +    hash = "sha256-lm/s9rc4/2TIT2mzIPwdFoPB9GZm4qluK2yVoL7KwnE";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];

Might also add ninja for faster building?
