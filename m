From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: migrate filesets to doc-comment format
Date: Sun, 14 Apr 2024 00:15:04 +0000
Message-ID: <303811.rc1564337450@nixpkgs.nixlore.dev>
In-Reply-To: <303811.patch.8cb43347ee9f@nixpkgs.nixlore.dev>
References: <303811@nixpkgs.nixlore.dev> <303811.patch.8cb43347ee9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303811#discussion_r1564337450
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -632,55 +758,72 @@ in {
> [...]
> -        This also means that e.g. for a file with name `.gitignore`,
> -        `hasExt "gitignore"` is true.
> +      This also means that e.g. for a file with name `.gitignore`,
> +      `hasExt "gitignore"` is true.
>  
> -      Other attributes may be added in the future.
> -    */
> +    Other attributes may be added in the future.

Also missing extra indentation on many of the lines here, they should all be part of the content for `predicate`.
