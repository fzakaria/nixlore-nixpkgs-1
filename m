From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Tue, 19 Mar 2024 12:53:34 +0000
Message-ID: <296284.rc1530308776@nixpkgs.nixlore.dev>
In-Reply-To: <296284.patch.e2a9e8c41268@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.patch.e2a9e8c41268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1530308776
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/default.nix b/pkgs/development/compilers/llvm/git/default.nix
> @@ -17,15 +17,20 @@
> [...]
> +    rev-version = "unstable-2024-03-16";
> +    sha256 = "sha256-xV33kx/8OZ2KLtaz25RmudDrlIX7nScauTykf87jyTE=";
> +}
>    # i.e.:
>    # {
>    #   version = /* i.e. "15.0.0" */;
>    #   rev = /* commit SHA */;
>    #   rev-version = /* human readable version; i.e. "unstable-2022-26-07" */;

```suggestion
  #   rev-version = /* human readable version; i.e. "15.0.0-unstable-2022-06-07" */;
```

What month corresponds to 26? Quattuorvigintember?
