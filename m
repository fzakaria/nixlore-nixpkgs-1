From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Update manuals bespoke syntax
Date: Tue, 31 Oct 2023 16:34:51 +0000
Message-ID: <264450.rc1377875990@nixpkgs.nixlore.dev>
In-Reply-To: <264450.patch.a63b9c15c9d8@nixpkgs.nixlore.dev>
References: <264450@nixpkgs.nixlore.dev> <264450.patch.a63b9c15c9d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264450#discussion_r1377875990
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -114,3 +119,75 @@ pear
> [...]
> +
> +```markdown
> +::: {.note}
> +Footnotes can be used to [shorten URLs][url-id] and keep the markdown readable.
> +:::
> +
> +[url-id]: https://github.com/NixOS/nixpkgs/blob/19d4f7dc485f74109bd66ef74231285ff797a823/doc/README.md
> +```

I think that's just a [link reference definition](https://spec.commonmark.org/0.30/#link-reference-definitions), it doesn't appear in the rendered document
