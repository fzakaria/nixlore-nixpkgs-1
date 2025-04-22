From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Tue, 22 Apr 2025 07:57:32 +0000
Message-ID: <388735.rc2053556955@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2048893261@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2048893261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2053556955
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth-zoo/default.nix b/pkgs/development/python-modules/unsloth-zoo/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    repo = "unsloth-zoo";
> +    owner = "unslothai";
> +    rev = "31fce522e291e95c3829dc8cc8ac29e03e6c0580";
> +    hash = "sha256-GGh5B1JF+Q0nRhpUqq7EkwN8X55dUtcZ1/9nmyYpmfQ=";
> +  };

It is, but only when there are tags/releases available.
Here it is not the case, so Pypi is preferable.
