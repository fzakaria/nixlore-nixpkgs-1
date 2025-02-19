From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Wed, 19 Feb 2025 20:32:55 +0000
Message-ID: <371541.rc1962334955@nixpkgs.nixlore.dev>
In-Reply-To: <371541.patch.cc354c451cb9@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.patch.cc354c451cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1962334955
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15960,6 +15960,7 @@ with pkgs;
>    samplv1 = libsForQt5.callPackage ../applications/audio/samplv1 { };
>  
>    beancount = with python3.pkgs; toPythonApplication beancount;
> +  beancount3 = with python3.pkgs; toPythonApplication beancount3;

```suggestion

  beancount_3 = with python3.pkgs; toPythonApplication beancount_3;
```
