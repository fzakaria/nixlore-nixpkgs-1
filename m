From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dspy: init at 3.0.0b2
Date: Thu, 01 May 2025 03:12:40 +0000
Message-ID: <403166.rc2069799032@nixpkgs.nixlore.dev>
In-Reply-To: <403166.patch.e5fb644a7a2c@nixpkgs.nixlore.dev>
References: <403166@nixpkgs.nixlore.dev> <403166.patch.e5fb644a7a2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403166#discussion_r2069799032
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dspy/default.nix b/pkgs/development/python-modules/dspy/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +  pname = "dspy";
> +  version = "2.6.22";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "stanfordnlp";
> +    repo = "dspy";
> +    rev = "refs/tags/${version}";

Oh, I thought the explicit qualification with `refs/tags/` was preferred to avoid ambiguity if a branch is created with the same name? E.g. https://discourse.nixos.org/t/why-is-the-r-ryantm-bot-using-refs-tags-in-the-version/20519
