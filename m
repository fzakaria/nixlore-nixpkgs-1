From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Sun, 24 Mar 2024 14:20:43 +0000
Message-ID: <296284.rc1536828141@nixpkgs.nixlore.dev>
In-Reply-To: <296284.patch.aac3118ab56b@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.patch.aac3118ab56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1536828141
X-GitHub-Login: ghost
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

```suggestion
```
