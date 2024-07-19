From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacswiki snippets: cleanup
Date: Fri, 19 Jul 2024 11:54:08 +0000
Message-ID: <328074.rc1684263863@nixpkgs.nixlore.dev>
In-Reply-To: <328074.rc1683821863@nixpkgs.nixlore.dev>
References: <328074@nixpkgs.nixlore.dev> <328074.rc1683821863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328074#discussion_r1684263863
X-GitHub-Login: AndersonTorres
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

https://github.com/NixOS/nixpkgs/pull/328417
