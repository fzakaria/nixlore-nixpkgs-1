From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Thu, 05 Jun 2025 10:32:02 +0000
Message-ID: <413097.rc2128519930@nixpkgs.nixlore.dev>
In-Reply-To: <413097.rc2128431547@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev> <413097.rc2128431547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097#discussion_r2128519930
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/get-nixos-module-maintainers/main.sh b/ci/eval/compare/get-nixos-module-maintainers/main.sh
> @@ -0,0 +1,89 @@
> [...]
> +    printf >&2 "ERROR: '%s' is not a file!\n" "$fname"
> +    retcode=1
> +    continue
> +  fi
> +
> +  # ensure the file is listed in ./nixos/modules/module-list.nix
> +  if ! $DO_FORCE; then
> +    relative_fname="$(realpath --relative-to=$REPO_ROOT/nixos/modules/ "$fname")"

done
