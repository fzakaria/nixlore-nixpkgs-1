From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tkinter-gl: init at 1.0
Date: Mon, 02 Jun 2025 19:13:12 +0000
Message-ID: <413285.rc2121960193@nixpkgs.nixlore.dev>
In-Reply-To: <413285.rc2121866033@nixpkgs.nixlore.dev>
References: <413285@nixpkgs.nixlore.dev> <413285.rc2121866033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413285#discussion_r2121960193
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter-gl/default.nix b/pkgs/development/python-modules/tkinter-gl/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "1.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "3-manifolds";
> +    repo = "tkinter_gl";
> +    # release of version 1.0
> +    rev = "6a8cd3af321738ed11bc067965a8e519bfc9dd41";

Alright, there is a tag now.
