From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.filecheck: 0.0.24 -> 1.0.1
Date: Thu, 20 Mar 2025 15:53:09 +0000
Message-ID: <391568.rc2005960346@nixpkgs.nixlore.dev>
In-Reply-To: <391568.r2703258503@nixpkgs.nixlore.dev>
References: <391568@nixpkgs.nixlore.dev> <391568.r2703258503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391568#discussion_r2005960346
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filecheck/default.nix b/pkgs/development/python-modules/filecheck/default.nix
> @@ -2,33 +2,33 @@
> [...]
>    meta = with lib; {
> -    changelog = "https://github.com/mull-project/FileCheck.py/releases/tag/v${version}";
> -    homepage = "https://github.com/mull-project/FileCheck.py";
> +    changelog = "https://github.com/antonlydike/filecheck/releases/tag/v${version}";
> +    homepage = "https://github.com/antonlydike/filecheck";
>      license = licenses.asl20;
> -    description = "Python port of LLVM's FileCheck, flexible pattern matching file verifier";
> +    description = "A Python-native clone of LLVMs FileCheck tool";

Nit: We try to avoid the use indefinite articles in descriptions

```suggestion
    description = "Python-native clone of LLVMs FileCheck tool";
```
