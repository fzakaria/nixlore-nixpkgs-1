From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Docs: highlight structure vision
Date: Thu, 19 Sep 2024 15:04:48 +0000
Message-ID: <342978.rc1767004982@nixpkgs.nixlore.dev>
In-Reply-To: <342978.rc1766540273@nixpkgs.nixlore.dev>
References: <342978@nixpkgs.nixlore.dev> <342978.rc1766540273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342978#discussion_r1767004982
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -2,10 +2,18 @@
> [...]
> +> For tutorials, guides and explanations, contribute to <https://nix.dev/> instead.
> +>
> +> We are actively working to generate **all** reference documentation from the [doc-comments](https://github.com/NixOS/rfcs/blob/master/rfcs/0145-doc-strings.md) present in code.
> +> This also provides the benefit of using `:doc` in the `nix repl` to view reference documentation locally on the fly.
> +
> +For reference documentation prefer Markdown files and code comments in the source code if supported yet.
> +
> +> We'are actively soliciting feedback for missing support. If your case is not supported open an issue starting with `Doc:`

Something like this?

```suggestion
> [!TIP]
> Feedback for improving support for parsing and rendering doc-comments is highly appreciated.
> [Open an issue](https://github.com/NixOS/nixpkgs/issues/new?labels=6.topic%3A+documentation&title=Doc%3A+) to request bugfixes or new features.
```



Would be better if you created an issue template where you ask for what you need to know directly, then link it here.
