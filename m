From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Mon, 29 Jul 2024 10:44:46 +0000
Message-ID: <326383.rc1695001096@nixpkgs.nixlore.dev>
In-Reply-To: <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1695001096
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -0,0 +1,99 @@
> [...]
> +    "foo.txt"
> +    "bar.txt"
> +  ];
> +  hello = "there";
> +}
> +```
> +
> +in the resulting derivaiton, every instance of `@hello@` will be replaced with

```suggestion
in the resulting derivation, every instance of `@hello@` will be replaced with
```
