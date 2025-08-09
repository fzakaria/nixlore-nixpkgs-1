From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .gitattributes: manage CRLF handling
Date: Sat, 09 Aug 2025 08:21:28 +0000
Message-ID: <424336.rc2264598524@nixpkgs.nixlore.dev>
In-Reply-To: <424336.rc2200908522@nixpkgs.nixlore.dev>
References: <424336@nixpkgs.nixlore.dev> <424336.rc2200908522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424336#discussion_r2264598524
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.gitattributes b/.gitattributes
> @@ -18,3 +18,15 @@ nixos/modules/module-list.nix merge=union
> [...]
>  ci/OWNERS linguist-language=CODEOWNERS
> +
> +# Avoid munging line endings when using Git for Windows, and instead keep files
> +# using LF line endings.  This particularly affects scripts committed in the
> +# nixpkgs repository.
> +#
> +# See https://github.com/NixOS/nixpkgs/issues/423762 for historical context.
> +* text=auto eol=lf

> Maybe we can shorten the explanation in [#424336 (comment)](https://github.com/NixOS/nixpkgs/pull/424336#discussion_r2201034231) (which I think is really good) a bit and put this as a comment into the `.gitattributes` file?

I'd still prefer to have a summarized comment explaining how this works in the `.gitattributes` file.
