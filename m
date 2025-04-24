From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages.bolt: add experimental bolt hook
Date: Thu, 24 Apr 2025 12:00:41 +0000
Message-ID: <375435.rc2058218972@nixpkgs.nixlore.dev>
In-Reply-To: <375435.patch.7ce253fab230@nixpkgs.nixlore.dev>
References: <375435@nixpkgs.nixlore.dev> <375435.patch.7ce253fab230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375435#discussion_r2058218972
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/bolt/default.nix b/pkgs/development/compilers/llvm/common/bolt/default.nix
> @@ -16,6 +16,7 @@
>    patches ? [ ],
>    devExtraCmakeFlags ? [ ],
>    fetchpatch,
> +  substituteAll,

Use `replaceVars` instead, see #395275.
