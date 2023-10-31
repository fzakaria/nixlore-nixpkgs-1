From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Update manuals bespoke syntax
Date: Tue, 31 Oct 2023 16:36:32 +0000
Message-ID: <264450.rc1377877983@nixpkgs.nixlore.dev>
In-Reply-To: <264450.patch.a63b9c15c9d8@nixpkgs.nixlore.dev>
References: <264450@nixpkgs.nixlore.dev> <264450.patch.a63b9c15c9d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264450#discussion_r1377877983
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -114,3 +119,75 @@ pear
> [...]
> +* ``...`` → …
> +* ``?....`` → ?..
> +* ``!....`` → !..
> +* ``????????`` → ???
> +* ``!!!!!`` → !!!
> +* ``,,,`` → ,
> +* ``--`` → &ndash
> +* ``---`` → &mdash

I'm wondering whether we need to document this at all, seems not very worthwhile, are any of these even used right now? Could we turn this extension off even and only enable it if it's actually needed?
