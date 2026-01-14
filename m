From: "igor-ramazanov" <igor-ramazanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Wed, 14 Jan 2026 07:37:21 +0000
Message-ID: <398667.rc2689312430@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2589551823@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2589551823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2689312430
X-GitHub-Login: igor-ramazanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headplane/package.nix b/pkgs/by-name/he/headplane/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  ];
> +
> +  dontCheckForBrokenSymlinks = true;
> +
> +  pnpmDeps = pnpm_10.fetchDeps {
> +    inherit (finalAttrs) pname version src;
> +    hash = pnpmDepsHash;
> +    fetcherVersion = 1;

Done, used the latest 3rd version of `fetchPnmpDeps`
