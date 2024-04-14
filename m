From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: migrate filesets to doc-comment format
Date: Sun, 14 Apr 2024 00:09:18 +0000
Message-ID: <303811.rc1564334897@nixpkgs.nixlore.dev>
In-Reply-To: <303811.patch.8cb43347ee9f@nixpkgs.nixlore.dev>
References: <303811@nixpkgs.nixlore.dev> <303811.patch.8cb43347ee9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303811#discussion_r1564334897
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -234,34 +264,47 @@ in {
> [...]
> +    # Inputs
> +
> +    `fileset`
> +
> +    : The file set to trace and return.
>  
>      This argument can also be a path,
>      which gets [implicitly coerced to a file set](#sec-fileset-path-coercion).

This content is for the same argument. The last 2 lines should have two extra spaces of indentation so it's rendered correctly.
