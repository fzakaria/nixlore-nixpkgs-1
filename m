From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mathemagix: init at 11126
Date: Wed, 24 Apr 2024 08:58:58 +0000
Message-ID: <305952.rc1577543916@nixpkgs.nixlore.dev>
In-Reply-To: <305952.rc1576479448@nixpkgs.nixlore.dev>
References: <305952@nixpkgs.nixlore.dev> <305952.rc1576479448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305952#discussion_r1577543916
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mathemagix/package.nix b/pkgs/by-name/ma/mathemagix/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  configureFlags = [ "--prefix=${placeholder "out"}" ];
> +
> +  meta = {
> +    description = "Mathemagix is a free computer algebra and analysis system. It consists of a high level language with a compiler and a series of mathematical libraries, some of which are written in C++.";
> +    homepage = "http://www.mathemagix.org/";
> +    license = lib.licenses.gpl3Only;

As far I've seen, all the licenses used in the project are GPL (https://subversion.renater.fr/anonscm/svn/mmx/mmxlight/LICENSE, https://subversion.renater.fr/anonscm/svn/mmx/jorix/LICENSE, https://subversion.renater.fr/anonscm/svn/mmx/caas/LICENSE, etc etc... ).
