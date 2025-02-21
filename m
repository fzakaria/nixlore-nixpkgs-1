From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Fri, 21 Feb 2025 17:18:48 +0000
Message-ID: <371541.rc1965905584@nixpkgs.nixlore.dev>
In-Reply-To: <371541.patch.cc354c451cb9@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.patch.cc354c451cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1965905584
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1587,7 +1587,9 @@ self: super: with self; {
>  
>    before-after = callPackage ../development/python-modules/before-after { };
>  
> -  beancount = callPackage ../development/python-modules/beancount { };
> +  beancount = callPackage ../development/python-modules/beancount/3.nix { };

```suggestion
  beancount = callPackage ../development/python-modules/beancount { };
```
