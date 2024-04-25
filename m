From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mathemagix: init at 11126
Date: Thu, 25 Apr 2024 06:31:44 +0000
Message-ID: <305952.rc1578939743@nixpkgs.nixlore.dev>
In-Reply-To: <305952.rc1576479448@nixpkgs.nixlore.dev>
References: <305952@nixpkgs.nixlore.dev> <305952.rc1576479448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305952#discussion_r1578939743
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

Are we all OK to move on as it is now and refine later on if needed?
