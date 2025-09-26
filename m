From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gemini-cli-nightly: init at 0.1.9-unstable-2025-07-08
Date: Fri, 26 Sep 2025 18:09:50 +0000
Message-ID: <423498.rc2383132345@nixpkgs.nixlore.dev>
In-Reply-To: <423498.patch.8b5ecc954604@nixpkgs.nixlore.dev>
References: <423498@nixpkgs.nixlore.dev> <423498.patch.8b5ecc954604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423498#discussion_r2383132345
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli-nightly/package.nix b/pkgs/by-name/ge/gemini-cli-nightly/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  cacert,
> +  curl,
> +  gnused,
> +  jq,
> +  nix-prefetch-github,
> +  prefetch-npm-deps,
> +  gitUpdater,
> +  ...

Nit: I think this can be removed
