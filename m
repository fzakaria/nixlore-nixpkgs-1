From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] flang,flang-rt: init for LLVM 21+
Date: Fri, 21 Mar 2025 20:37:03 +0000
Message-ID: <391942.rc2008301710@nixpkgs.nixlore.dev>
In-Reply-To: <391942.patch.11f9ea159871@nixpkgs.nixlore.dev>
References: <391942@nixpkgs.nixlore.dev> <391942.patch.11f9ea159871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391942#discussion_r2008301710
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/flang-rt/default.nix b/pkgs/development/compilers/llvm/common/flang-rt/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +        cp -r ${monorepoSrc}/third-party "$out/third-party"
> +
> +        cp -r ${monorepoSrc}/flang-rt "$out"/flang-rt
> +        cp -r ${monorepoSrc}/flang "$out"/flang
> +        cp -r ${monorepoSrc}/runtimes "$out"/runtimes
> +      '')
> +    else
> +      src;

These can just sit inside like in #389873
