From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sat, 21 Feb 2026 11:03:06 +0000
Message-ID: <376299.rc2836086770@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2793137442@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2793137442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2836086770
X-GitHub-Login: eveeifyeve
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

I have made a pr for this: https://github.com/Mic92/nix-update/pull/557 I will mark this resolved for now but I will make this a block for the pr to be merged.
