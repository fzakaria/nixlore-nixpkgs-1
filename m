From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gccNGPackages: init
Date: Fri, 11 Jul 2025 14:19:18 +0000
Message-ID: <414299.rc2200862417@nixpkgs.nixlore.dev>
In-Reply-To: <414299.rc2191031255@nixpkgs.nixlore.dev>
References: <414299@nixpkgs.nixlore.dev> <414299.rc2191031255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414299#discussion_r2200862417
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
> @@ -0,0 +1,246 @@
> [...]
> +    #
> +    # In Git: https://github.com/Ericson2314/gcc/tree/prog-target-14
> +    #
> +    # This is all 3 commits squashed.
> +    (getVersionFile "gcc/find-prefixed-progs.patch")
> +    (getVersionFile "gcc/custom-threading-model.patch")
> +
> +    # TODO: fix up and send to upstream

Actually find waiting on some of the other patches, as we might get feedback on how the exe lookup ought to work in general one one patch that would affect the other patches
