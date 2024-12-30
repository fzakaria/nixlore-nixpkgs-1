From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: remove outdated references to CODEOWNERS
Date: Mon, 30 Dec 2024 22:35:02 +0000
Message-ID: <369505.rc1899827562@nixpkgs.nixlore.dev>
In-Reply-To: <369505.patch.bb72703fd999@nixpkgs.nixlore.dev>
References: <369505@nixpkgs.nixlore.dev> <369505.patch.bb72703fd999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369505#discussion_r1899827562
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -23,7 +23,7 @@ for the maintainers to provide feedback.
>  
>  For critical packages, this convention needs to be negotiated with the
>  maintainer. A critical package is one that causes mass-rebuild, or where an
> -author is listed in the [`CODEOWNERS`](../.github/CODEOWNERS) file.
> +author is listed in the [`OWNERS`](../ci/OWNERS) file.

I feel like this whole paragraph has been wrong for a while. `OWNERS` is for things that don't have a `meta.maintainers` as well, that may or may not be critical.
