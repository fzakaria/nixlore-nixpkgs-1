From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-cte: 1.3.3 -> 2.0.0
Date: Wed, 02 Jul 2025 19:11:54 +0000
Message-ID: <421865.rc2180798204@nixpkgs.nixlore.dev>
In-Reply-To: <421865.patch.fe26703f5469@nixpkgs.nixlore.dev>
References: <421865@nixpkgs.nixlore.dev> <421865.patch.fe26703f5469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421865#discussion_r2180798204
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-unmagic/default.nix b/pkgs/development/python-modules/pytest-unmagic/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pythonImportsCheck = [ "unmagic" ];
> +
> +  meta = {
> +    description = "Pytest fixtures with conventional import semantics";
> +    homepage = "https://github.com/dimagi/pytest-unmagic";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ jopejoe1 ];
> +  };

No `platforms =` on purpose?
