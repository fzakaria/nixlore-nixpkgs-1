From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fac: 2.0.0 -> 2.0.0-unstable-2023-12-29
Date: Sat, 20 Jan 2024 16:58:53 +0000
Message-ID: <277888.rc1460547838@nixpkgs.nixlore.dev>
In-Reply-To: <277888.patch.b47e7bf35c9d@nixpkgs.nixlore.dev>
References: <277888@nixpkgs.nixlore.dev> <277888.patch.b47e7bf35c9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277888#discussion_r1460547838
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fac/package.nix b/pkgs/by-name/fa/fac/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = {
> +    description = "CUI for fixing git conflicts";
> +    homepage = "https://github.com/mkchoi212/fac";
> +    changelog = "https://github.com/mkchoi212/fac/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ dtzWill ];
> +  };

Missing `meta.mainProgram` and sort attributes alphabetically.
