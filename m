From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gaphor: 2.8.2 -> 2.26.0
Date: Sun, 18 Aug 2024 17:58:25 +0000
Message-ID: <335627.rc1721030214@nixpkgs.nixlore.dev>
In-Reply-To: <335627.patch.503bea4333cf@nixpkgs.nixlore.dev>
References: <335627@nixpkgs.nixlore.dev> <335627.patch.503bea4333cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335627#discussion_r1721030214
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/better-exceptions/default.nix b/pkgs/development/python-modules/better-exceptions/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pythonImportsCheck = [ "better_exceptions" ];
> +
> +  # As noted by @WolfangAukang, some check files need to be disabled because of various errors, same with some tests.
> +  # After disabling and running the build, no tests are collected.
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Pretty and more helpful exceptions in Python, automatically.";

```suggestion
    description = "Pretty and more helpful exceptions in Python, automatically";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
