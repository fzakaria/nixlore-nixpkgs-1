From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] flang,flang-rt: init for LLVM 21+
Date: Fri, 21 Mar 2025 20:37:59 +0000
Message-ID: <391942.rc2008302531@nixpkgs.nixlore.dev>
In-Reply-To: <391942.patch.11f9ea159871@nixpkgs.nixlore.dev>
References: <391942@nixpkgs.nixlore.dev> <391942.patch.11f9ea159871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391942#discussion_r2008302531
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/flang/default.nix b/pkgs/development/compilers/llvm/common/flang/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    langCC = false;
> +    langFortran = true;
> +    isClang = true;
> +
> +    hardeningUnsupportedFlags = [
> +      "zerocallusedregs"
> +      "stackprotector"
> +    ];

Why aren't these on the toplevel and inside `passthru`?
