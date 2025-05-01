From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dspy: init at 3.0.0b2
Date: Thu, 01 May 2025 13:51:30 +0000
Message-ID: <403166.rc2070293272@nixpkgs.nixlore.dev>
In-Reply-To: <403166.patch.e5fb644a7a2c@nixpkgs.nixlore.dev>
References: <403166@nixpkgs.nixlore.dev> <403166.patch.e5fb644a7a2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403166#discussion_r2070293272
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magicattr/default.nix b/pkgs/development/python-modules/magicattr/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "magicattr";
> +  version = "0.1.6";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "frmdstryr";
> +    repo = "magicattr";
> +    tag = version;

oof, thanks. Fixed.
