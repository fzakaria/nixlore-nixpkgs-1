From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.filecheck: 0.0.24 -> 1.0.2
Date: Mon, 07 Jul 2025 17:45:38 +0000
Message-ID: <423230.rc2190715372@nixpkgs.nixlore.dev>
In-Reply-To: <423230.patch.d6b0a9a2902f@nixpkgs.nixlore.dev>
References: <423230@nixpkgs.nixlore.dev> <423230.patch.d6b0a9a2902f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423230#discussion_r2190715372
X-GitHub-Login: mdaniels5757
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
> +    description = "Python-native clone of LLVMs FileCheck tool";

One small thing:

```suggestion
    description = "Python-native clone of LLVM's FileCheck tool";
```

:)
