From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.fcsl-pcm: init at 2.2.0
Date: Mon, 07 Jul 2025 17:00:50 +0000
Message-ID: <423151.rc2190644093@nixpkgs.nixlore.dev>
In-Reply-To: <423151.patch.c139b02c9214@nixpkgs.nixlore.dev>
References: <423151@nixpkgs.nixlore.dev> <423151.patch.c139b02c9214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423151#discussion_r2190644093
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/fcsl-pcm/default.nix b/pkgs/development/coq-modules/fcsl-pcm/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    mathcomp-algebra
> +    stdlib
> +  ];
> +
> +  meta = with lib; {
> +    description = "Coq library of Partial Commutative Monoids";
> +    license = licenses.asl20;
> +  };

```suggestion
  meta = {
    description = "Coq library of Partial Commutative Monoids";
    license = lib.licenses.asl20;
  };
```
Also, maintainers must be set, most preferably to yourself
