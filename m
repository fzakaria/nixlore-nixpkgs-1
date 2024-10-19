From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.torchbench: 0.0.31
Date: Sat, 19 Oct 2024 00:53:55 +0000
Message-ID: <349472.rc1807128028@nixpkgs.nixlore.dev>
In-Reply-To: <349472.patch.cf5c8c3369f0@nixpkgs.nixlore.dev>
References: <349472@nixpkgs.nixlore.dev> <349472.patch.cf5c8c3369f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349472#discussion_r1807128028
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monkeytype/default.nix b/pkgs/development/python-modules/monkeytype/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    "test_caller_handles_callee_exception"
> +    "test_generator_trace"
> +    "test_return_none"
> +    "test_access_property"
> +  ];
> +
> +  meta = {
> +    description = "A Python library that generates static type annotations by collecting runtime types";

```suggestion
    description = "Python library that generates static type annotations by collecting runtime types";
```
> Not start with definite (“The”) or indefinite (“A”/“An”) article.

https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
