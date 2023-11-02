From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Update manuals bespoke syntax
Date: Thu, 02 Nov 2023 10:54:57 +0000
Message-ID: <264450.rc1379925498@nixpkgs.nixlore.dev>
In-Reply-To: <264450.patch.a63b9c15c9d8@nixpkgs.nixlore.dev>
References: <264450@nixpkgs.nixlore.dev> <264450.patch.a63b9c15c9d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264450#discussion_r1379925498
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -114,3 +119,74 @@ pear
> [...]
> +
> +#### Link reference definitions
> +
> +Links can reference a label, for example, to make the link target reusable:
> +
> +```markdown
> +::: {.note}
> +Link referencess can also be used to [shorten URLs][url-id] and keep the markdown readable.

```suggestion
Reference links can also be used to [shorten URLs][url-id] and keep the markdown readable.
```
