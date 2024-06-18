From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: pin llvmPackages_18
Date: Tue, 18 Jun 2024 03:58:59 +0000
Message-ID: <319989.rc1643726367@nixpkgs.nixlore.dev>
In-Reply-To: <319989.patch.68c577f15b02@nixpkgs.nixlore.dev>
References: <319989@nixpkgs.nixlore.dev> <319989.patch.68c577f15b02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319989#discussion_r1643726367
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/odin/default.nix b/pkgs/development/compilers/odin/default.nix
> @@ -1,6 +1,6 @@
>  { lib
>  , fetchFromGitHub
> -, llvmPackages_13
> +, llvmPackages_18

```suggestion
, llvmPackages
```
This is not the right way of overriding the version of a package.
This should be: `llvmPackages` or else the interface is going to change for overrides.
