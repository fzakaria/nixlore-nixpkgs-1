From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Sun, 18 Feb 2024 19:44:08 +0000
Message-ID: <289664.rc1493832179@nixpkgs.nixlore.dev>
In-Reply-To: <289664.patch.b1770031c64a@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev> <289664.patch.b1770031c64a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#discussion_r1493832179
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler-ui/package.nix b/pkgs/by-name/gi/gitbutler-ui/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    hash = "sha256-DutsgMlYBITzD65Zbq1OlbmY20RogogN57flGn9x06c=";
> +  };
> +
> +  sourceRoot = "${src.name}/gitbutler-ui";
> +
> +  # The package.json must use spaces instead of upstream's tabs to pass Nixpkgs
> +  # CI.
> +  # To generate the Yarn lockfile, run `yarn install`.

Have you tried `pnpm-lock-export`?
