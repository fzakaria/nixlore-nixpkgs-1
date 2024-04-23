From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mathemagix: init at 11126
Date: Tue, 23 Apr 2024 15:38:50 +0000
Message-ID: <305952.rc1576479448@nixpkgs.nixlore.dev>
In-Reply-To: <305952.patch.647738b3277a@nixpkgs.nixlore.dev>
References: <305952@nixpkgs.nixlore.dev> <305952.patch.647738b3277a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305952#discussion_r1576479448
X-GitHub-Login: Aleksanaa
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

Any source? https://subversion.renater.fr/anonscm/svn/mmx/numerix/install-sh and https://subversion.renater.fr/anonscm/svn/mmx/configure for example are not GPL3
