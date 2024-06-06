From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Thu, 06 Jun 2024 11:59:40 +0000
Message-ID: <289664.rc1629390120@nixpkgs.nixlore.dev>
In-Reply-To: <289664.patch.b1770031c64a@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev> <289664.patch.b1770031c64a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#discussion_r1629390120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler-ui/package.nix b/pkgs/by-name/gi/gitbutler-ui/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  # There is no way to import the tagged pnpm lockfile, so make sure to test the
> +  # result thoughly as dependency versions may differ from the release.
> +  packageJSON = ./package.json;
> +  yarnLock = ./yarn.lock;
> +  offlineCache = fetchYarnDeps {
> +    inherit yarnLock;
> +    hash = "sha256-rggtkfE6An8It0Rvgfk0J8JHpg0NbLiweRsz0nM/tzM=";
> +  };

#290715 👀
