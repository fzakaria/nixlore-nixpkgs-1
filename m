From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: migrate filesets to doc-comment format
Date: Sun, 14 Apr 2024 00:11:35 +0000
Message-ID: <303811.rc1564335835@nixpkgs.nixlore.dev>
In-Reply-To: <303811.patch.8cb43347ee9f@nixpkgs.nixlore.dev>
References: <303811@nixpkgs.nixlore.dev> <303811.patch.8cb43347ee9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303811#discussion_r1564335835
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -286,83 +329,98 @@ in {
> [...]
> -        fileset = ./.;
> -      }
> -      => <error>
> +    # Inputs
> +
> +    Takes an attribute set with the following attributes
> +
> +    ## root (required, Path)

Ideally this shouldn't be a heading, but instead continue to be a definition list just like with other functions. Is there a reason why you wanted to turn them into headings?
