From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Sun, 24 Mar 2024 16:55:51 +0000
Message-ID: <296284.rc1536862346@nixpkgs.nixlore.dev>
In-Reply-To: <296284.rc1536828141@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.rc1536828141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1536862346
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/18/libunwind/default.nix b/pkgs/development/compilers/llvm/18/libunwind/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    cd ../${pname}
> +    chmod -R u+w .
> +  '';
> +
> +  postPatch = ''
> +    cd ../runtimes
> +  '';
> +

Done
