From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Sun, 28 Jul 2024 20:30:40 +0000
Message-ID: <326383.rc1694319473@nixpkgs.nixlore.dev>
In-Reply-To: <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1694319473
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -0,0 +1,92 @@
> [...]
> +    "foo.txt"
> +    "bar.txt"
> +  ];
> +  hello = "there";
> +}
> +```
> +
> +one would expect to find every instance of `@hello@` to be replaced with `there` in `$out/foo.txt`

Can you use passive voice. Describe the actual output that the function produces.
e,g,

> every instance of `@hello@` will be replaced with `there` in `$out/foo.txt` and `$out/bar.txt`
> `baz.txt` wont be processed nor will it appear in `$out`.
