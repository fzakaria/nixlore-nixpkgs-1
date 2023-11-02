From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Update manuals bespoke syntax
Date: Thu, 02 Nov 2023 10:57:07 +0000
Message-ID: <264450.rc1379927762@nixpkgs.nixlore.dev>
In-Reply-To: <264450.patch.a63b9c15c9d8@nixpkgs.nixlore.dev>
References: <264450@nixpkgs.nixlore.dev> <264450.patch.a63b9c15c9d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264450#discussion_r1379927762
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -114,3 +119,74 @@ pear
> [...]
> +[url-id]: https://github.com/NixOS/nixpkgs/blob/19d4f7dc485f74109bd66ef74231285ff797a823/doc/README.md
> +```
> +
> +This syntax is taken from [CommonMark](https://spec.commonmark.org/0.30/#link-reference-definitions).
> +
> +#### Typographic replacements
> +
> +Typographic replacements are enabled. For a list of  possible replacement examples check [here](https://github.com/executablebooks/markdown-it-py/blob/3613e8016ecafe21709471ee0032a90a4157c2d1/markdown_it/rules_core/replacements.py#L1-L15).

```suggestion
Typographic replacements are enabled. Check the [list of possible replacement patterns check](https://github.com/executablebooks/markdown-it-py/blob/3613e8016ecafe21709471ee0032a90a4157c2d1/markdown_it/rules_core/replacements.py#L1-L15).
```
