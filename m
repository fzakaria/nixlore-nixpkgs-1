From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tomlplusplus: improve derivation
Date: Sun, 01 Sep 2024 20:04:44 +0000
Message-ID: <338825.rc1740186420@nixpkgs.nixlore.dev>
In-Reply-To: <338825.patch.6e6fc8e967a8@nixpkgs.nixlore.dev>
References: <338825@nixpkgs.nixlore.dev> <338825.patch.6e6fc8e967a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338825#discussion_r1740186420
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomlplusplus/package.nix b/pkgs/by-name/to/tomlplusplus/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.pkg-config = testers.hasPkgConfigModules {
> +      package = finalAttrs.finalPackage;
> +    };
> +  };
> +
> +  meta = with lib; {

no `meta.mainProgram` ?
