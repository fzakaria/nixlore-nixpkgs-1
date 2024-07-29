From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Mon, 29 Jul 2024 10:41:46 +0000
Message-ID: <326383.rc1694997656@nixpkgs.nixlore.dev>
In-Reply-To: <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1694997656
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -0,0 +1,99 @@
> [...]
> +  ];
> +}
> +```
> +
> +## `pkgs.substituteAll` {#pkgs-substituteall}
> +
> +`pkgs.substituteAll` substitutes all instances of `@varName@` (`@`s included)
> +in file file `src` with the value of the corresponding environment variable. As

Somehow duplicate, maybe because i did a wrong suggestion.

```suggestion
in file `src` with the value of the corresponding environment variable. As
```
