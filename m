From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-diagnostic: migrate from nodePackages
Date: Sat, 13 Jul 2024 20:56:55 +0000
Message-ID: <323500.rc1676945581@nixpkgs.nixlore.dev>
In-Reply-To: <323500.patch.65c30b34ca24@nixpkgs.nixlore.dev>
References: <323500@nixpkgs.nixlore.dev> <323500.patch.65c30b34ca24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323500#discussion_r1676945581
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coc-diagnostic/package.nix b/pkgs/by-name/co/coc-diagnostic/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  nativeBuildInputs = [
> +    yarnConfigHook
> +    yarnBuildHook
> +    nodejs
> +    npmHooks.npmInstallHook
> +  ];
> +
> +  # installPhase = ''

Comment-for-testing, is this working?
