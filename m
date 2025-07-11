From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] models-dev: init at 0-unstable-2025-07-14
Date: Fri, 11 Jul 2025 18:24:23 +0000
Message-ID: <424373.rc2201494212@nixpkgs.nixlore.dev>
In-Reply-To: <424373.rc2201479984@nixpkgs.nixlore.dev>
References: <424373@nixpkgs.nixlore.dev> <424373.rc2201479984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424373#discussion_r2201494212
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    "aarch64-linux" = "sha256-nJgFnszwvknqA21uaqlGQQ1x+4ztKx0/tEvcNrv1LJg=";
> +    "x86_64-darwin" = "sha256-Un6UxmvsmBuDdUwcWnu4qb0nPN1V1PFJi4VGVkNh/YU=";
> +    "x86_64-linux" = "sha256-nlL+Ayacxz4fm404cABORSVGQcNxb3cB4mOezkrI90U=";
> +  };
> +in
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "models-dev";
> +  version = "1295b9d";

Sure, makes sense. Wasn't sure how to do this. I opened an [issue](https://github.com/sst/models.dev/issues/46) about changing to releases/tags in the future, which would make it easier to stay up to date.
