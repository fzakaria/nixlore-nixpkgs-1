From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacswiki snippets: cleanup
Date: Fri, 19 Jul 2024 05:42:50 +0000
Message-ID: <328074.rc1683821863@nixpkgs.nixlore.dev>
In-Reply-To: <328074@nixpkgs.nixlore.dev>
References: <328074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328074#discussion_r1683821863
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/perl-completion/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/perl-completion/default.nix
> @@ -1,20 +1,20 @@
> [...]
> -  };
> +  inherit (emacswiki) version src;
>  
> -  version = "1.10";
> +  files = ''("perl-completion.el")'';
>  
>    meta = {
> -    broken = true;

Let's delete this.  It have been [broken][1] for about two years.  Since no one fixes it, presumably no one uses it.

[1]: https://github.com/NixOS/nixpkgs/commit/25e04fc2b512f4462b85cd7ed4b9415028e6c982
