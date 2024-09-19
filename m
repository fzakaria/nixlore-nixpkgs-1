From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Docs: highlight structure vision
Date: Thu, 19 Sep 2024 13:13:26 +0000
Message-ID: <342978.rc1766812075@nixpkgs.nixlore.dev>
In-Reply-To: <342978.rc1766537404@nixpkgs.nixlore.dev>
References: <342978@nixpkgs.nixlore.dev> <342978.rc1766537404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342978#discussion_r1766812075
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -2,10 +2,18 @@
> [...]
> +>
> +> Going forward, this folder should only contain **[reference](https://nix.dev/contributing/documentation/diataxis#reference) documentation**.
> +> For tutorials, guides and explanations, contribute to <https://nix.dev/> instead.
> +>
> +> We are actively working to generate **all** reference documentation from the [doc-comments](https://github.com/NixOS/rfcs/blob/master/rfcs/0145-doc-strings.md) present in code.
> +> This also provides the benefit of using `:doc` in the `nix repl` to view reference documentation locally on the fly.
> +
> +For reference documentation prefer Markdown files and code comments in the source code if supported yet.

Doc-comments are not only relevant for contributors. They are reference documentation which is usually public.

Markdown files next to .nix files could be used if doc-comments directly in the nix source would be too big.
The nixdoc support is ready for this: https://github.com/nix-community/nixdoc/pull/114
But we didn't merge it. I guess we have a bootstrapping problem then.
