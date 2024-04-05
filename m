From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/your_spotify: init at 1.10.1
Date: Fri, 05 Apr 2024 12:30:37 +0000
Message-ID: <293817.rc1553542454@nixpkgs.nixlore.dev>
In-Reply-To: <293817.rc1553531362@nixpkgs.nixlore.dev>
References: <293817@nixpkgs.nixlore.dev> <293817.rc1553531362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293817#discussion_r1553542454
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/your_spotify/package.nix b/pkgs/by-name/yo/your_spotify/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      export NODE_ENV="production"
> +      yarn install --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive
> +      patchShebangs node_modules/
> +
> +      runHook postBuild
> +    '';
> +    nativeBuildInputs = [makeWrapper yarn prefetch-yarn-deps];
> +    installPhase = ''

fixed.
