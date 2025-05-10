From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add instructions to load development utilities
Date: Sat, 10 May 2025 17:24:31 +0000
Message-ID: <405658.rc2083252330@nixpkgs.nixlore.dev>
In-Reply-To: <405658.rc2082516728@nixpkgs.nixlore.dev>
References: <405658@nixpkgs.nixlore.dev> <405658.rc2082516728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405658#discussion_r2083252330
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/contributing-to-this-manual.chapter.md b/nixos/doc/manual/contributing-to-this-manual.chapter.md
> @@ -17,6 +17,10 @@ There's also [a convenient development daemon](https://nixos.org/manual/nixpkgs/
>  
>  The above instructions don't deal with the appendix of available `configuration.nix` options, and the manual pages related to NixOS. These are built, and written in a different location and in a different format, as explained in the next sections.
>  
> +## Shell utilities {#sec-contributing-shell}
> +
> +Check the instructions provided in the [Nixpkgs manual docs README](../../../doc/README.md#shell-utilities).

To be honest, the only reason I did this is because otherwise the sections get mostly repeated.

Does it make sense to replicate the text with only the folder being different?
