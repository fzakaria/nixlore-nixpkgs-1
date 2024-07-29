From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pcre2-py: init at 0.4.0
Date: Mon, 29 Jul 2024 13:11:39 +0000
Message-ID: <330193.rc1695205062@nixpkgs.nixlore.dev>
In-Reply-To: <330193.patch.a6fd49dbc1c3@nixpkgs.nixlore.dev>
References: <330193@nixpkgs.nixlore.dev> <330193.patch.a6fd49dbc1c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330193#discussion_r1695205062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pcre2-py/default.nix b/pkgs/development/python-modules/pcre2-py/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    [
> +      haskellPackages.bz2
> +      haskellPackages.memfd
> +    ]
> +    ++ [
> +      build
> +      bzip2
> +      # to avoid error in required build-dependencies cmake

Why not patch it out if it just fixes an error?
