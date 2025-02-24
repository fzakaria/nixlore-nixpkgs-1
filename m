From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 24 Feb 2025 20:21:30 +0000
Message-ID: <376299.rc1968365144@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc1966900543@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc1966900543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r1968365144
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh b/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh
> @@ -0,0 +1,56 @@
> [...]
> +        --offline \
> +        --ignore-scripts \
> +        "${bunInstallFlags[@]}" \
> +        --frozen-lockfile
> +
> +    echo "Patching scripts"
> +
> +    patchShebangs node_modules/{*,.*}

Yeah that how it works it's ment to add the path to every folder inside of the node_modules, so this is correct.
