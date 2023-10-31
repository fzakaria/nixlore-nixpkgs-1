From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Update manuals bespoke syntax
Date: Tue, 31 Oct 2023 17:17:12 +0000
Message-ID: <264450.rc1377928155@nixpkgs.nixlore.dev>
In-Reply-To: <264450.rc1377877983@nixpkgs.nixlore.dev>
References: <264450@nixpkgs.nixlore.dev> <264450.rc1377877983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264450#discussion_r1377928155
X-GitHub-Login: fricklerhandwerk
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

We probably don't have to write them out explicitly as that would be maintenance burden, but adding a permalink is good IMO.
