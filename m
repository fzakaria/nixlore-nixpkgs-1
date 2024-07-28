From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Sun, 28 Jul 2024 23:15:09 +0000
Message-ID: <326383.rc1694356095@nixpkgs.nixlore.dev>
In-Reply-To: <326383.rc1694319473@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.rc1694319473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1694356095
X-GitHub-Login: n8henrie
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

I think you mean active voice -- yes, happy to make that change.
