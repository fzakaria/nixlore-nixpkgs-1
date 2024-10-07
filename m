From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] antora-lunr-extension: init at 1.0.0-alpha.8
Date: Mon, 07 Oct 2024 17:27:18 +0000
Message-ID: <332341.rc1790616004@nixpkgs.nixlore.dev>
In-Reply-To: <332341.patch.6248c46b275c@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev> <332341.patch.6248c46b275c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341#discussion_r1790616004
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antora/test/default.nix b/pkgs/by-name/an/antora/test/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    git init &&
> +      git \
> +      -c user.email="" \
> +      -c user.name="name" \
> +      commit \
> +      --allow-empty \
> +      --allow-empty-message \
> +      --message ""

Check out https://github.com/NixOS/nixpkgs/blob/36dd24b460b6c4c7a64cf44bdfbe2f57ed6437ef/pkgs/development/compilers/flutter/flutter.nix#L78-L83 for a more "nixpkgs" way to do this

I don't have a big problem with this though.
