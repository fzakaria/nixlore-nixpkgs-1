From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.selectolax: init at 0.3.28
Date: Sun, 23 Mar 2025 22:45:17 +0000
Message-ID: <392520.rc2009278490@nixpkgs.nixlore.dev>
In-Reply-To: <392520.patch.c150ed7d27c7@nixpkgs.nixlore.dev>
References: <392520@nixpkgs.nixlore.dev> <392520.patch.c150ed7d27c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392520#discussion_r2009278490
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/selectolax/default.nix b/pkgs/development/python-modules/selectolax/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "selectolax";
> +  version = "0.3.28";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-iuPalyYbV77VH6mwPEiJhfbc/y4uREcaqfXiwXzBxFo=";
> +  };

fetchFromGitHub is preferred unless there is a compelling reason to use Pypi.
