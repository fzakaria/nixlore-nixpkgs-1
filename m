From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reason: refactor
Date: Fri, 08 Nov 2024 08:07:59 +0000
Message-ID: <354421.rc1833885346@nixpkgs.nixlore.dev>
In-Reply-To: <354421.patch.71bab5ac258e@nixpkgs.nixlore.dev>
References: <354421@nixpkgs.nixlore.dev> <354421.patch.71bab5ac258e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354421#discussion_r1833885346
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/reason/default.nix b/pkgs/development/compilers/reason/default.nix
> @@ -1,65 +1,45 @@
> [...]
>      hello = callPackage ./tests/hello { };
>    };
>  
>    meta = with lib; {
>      homepage = "https://reasonml.github.io/";
>      downloadPage = "https://github.com/reasonml/reason";
> -    description = "Facebook's friendly syntax to OCaml";
> +    description = "A user-friendly programming language built on OCaml";

```suggestion
    description = "User-friendly programming language built on OCaml";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
