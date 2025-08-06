From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.godirect: init at 1.1.4
Date: Wed, 06 Aug 2025 08:25:56 +0000
Message-ID: <392793.rc2256351325@nixpkgs.nixlore.dev>
In-Reply-To: <392793.rc2255617779@nixpkgs.nixlore.dev>
References: <392793@nixpkgs.nixlore.dev> <392793.rc2255617779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392793#discussion_r2256351325
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/godirect/default.nix b/pkgs/development/python-modules/godirect/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pyproject = true;
> +
> +  # https://github.com/VernierST/godirect-py/issues/34
> +  src = fetchgit {
> +    url = "https://github.com/VernierST/godirect-py.git";
> +    rev = "e1ce7c512974587840d9081c5ee03dcd246fd2b3";
> +    hash = "sha256-YIi3U/txlocBTSfxQpvkN1BIc+bLPWoH1FRe85EEMuU=";
> +  };

Can fetchFromGitHub fetch by rev?
