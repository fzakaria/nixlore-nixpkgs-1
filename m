From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.highctidh: init at 1.0.2025051200
Date: Sun, 11 May 2025 21:55:43 +0000
Message-ID: <402850.rc2083630485@nixpkgs.nixlore.dev>
In-Reply-To: <402850.patch.48ad608c3b41@nixpkgs.nixlore.dev>
References: <402850@nixpkgs.nixlore.dev> <402850.patch.48ad608c3b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402850#discussion_r2083630485
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/highctidh/default.nix b/pkgs/development/python-modules/highctidh/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  version = "1.0.2024060500";
> +  pyproject = true;
> +
> +  src = fetchgit {
> +    url = "https://codeberg.org/vula/highctidh";
> +    rev = "v${version}";
> +    hash = "sha256-TyD5KzUz89RBxsSZeJYOkIzD29DF0BjizpMnsTpFOHI=";
> +  };

use fetchFromGitea here instead please.
