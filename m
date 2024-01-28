From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-black-colors: init at 0-unstable-2020-12-17
Date: Sun, 28 Jan 2024 17:45:09 +0000
Message-ID: <284580.rc1468909349@nixpkgs.nixlore.dev>
In-Reply-To: <284580.rc1468909205@nixpkgs.nixlore.dev>
References: <284580@nixpkgs.nixlore.dev> <284580.rc1468909205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284580#discussion_r1468909349
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-black-colors/package.nix b/pkgs/by-name/ma/material-black-colors/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    mkdir -p $out/share/icons
> +    ${if colorVariants != [] then ''
> +    name= cp -r \
> +      ${lib.optionalString (colorVariants != []) toString colorVariants} \
> +      $out/share/icons/
> +    ''
> +    else ''
> +      cp -rf MB-Blueberry-Suru-GLOW MB-Cherry-Suru-GLOW MB-Lime-Suru-GLOW MB-Mango-Suru-GLOW MB-Pistachio-Suru-GLOW MB-Plum-Suru-GLOW Material-Black-Blueberry-Numix-FLAT Material-Black-Blueberry-Numix Material-Black-Blueberry-Suru Material-Black-Cherry-Numix-FLAT Material-Black-Cherry-Numix Material-Black-Cherry-Suru Material-Black-Lime-Numix-FLAT Material-Black-Lime-Numix Material-Black-Lime-Suru Material-Black-Mango-Numix-FLAT Material-Black-Mango-Numix Material-Black-Mango-Suru Material-Black-Pistachio-Numix-FLAT Material-Black-Pistachio-Numix Material-Black-Pistachio-Suru Material-Black-Plum-Numix-FLAT Material-Black-Plum-Numix Material-Black-Plum-Suru $out/share/icons/

> Can we dedupe this list with the one at the top and add some line breaks to short the line?

Dedupe the list how? Do you have an idea in mind?
