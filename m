From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Docs: highlight structure vision
Date: Thu, 19 Sep 2024 14:57:48 +0000
Message-ID: <342978.rc1766993494@nixpkgs.nixlore.dev>
In-Reply-To: <342978.rc1766537404@nixpkgs.nixlore.dev>
References: <342978@nixpkgs.nixlore.dev> <342978.rc1766537404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342978#discussion_r1766993494
X-GitHub-Login: fricklerhandwerk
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

But then I don't understand the new sentence at all. What else could people even use for documentation except markdown and source comments? The original sentence was a hint for separating end-user and contributor documentation, so it's unrelated to the highlighted note on using doc-comments, which is why I don't think it should even be touched.
