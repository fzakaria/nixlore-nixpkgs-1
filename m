From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Wed, 11 Feb 2026 12:53:37 +0000
Message-ID: <376299.rc2793137442@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.2820f8b92d58@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.2820f8b92d58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2793137442
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -151,12 +103,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>      jsonschema = "${placeholder "out"}/share/opencode/schema.json";
> -    updateScript = nix-update-script {
> -      extraArgs = [
> -        "--subpackage"
> -        "node_modules"
> -      ];
> -    };
> +    updateScript = nix-update-script { };

Is updating the configHook supported by nix-update?
