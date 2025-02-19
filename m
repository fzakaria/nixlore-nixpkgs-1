From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Wed, 19 Feb 2025 20:33:03 +0000
Message-ID: <371541.rc1962335098@nixpkgs.nixlore.dev>
In-Reply-To: <371541.patch.cc354c451cb9@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.patch.cc354c451cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1962335098
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1587,6 +1587,8 @@ self: super: with self; {
>  
>    beancount = callPackage ../development/python-modules/beancount { };
>  
> +  beancount3 = callPackage ../development/python-modules/beancount/3.nix { };

```suggestion
  beancount_3 = callPackage ../development/python-modules/beancount/3.nix { };
```
