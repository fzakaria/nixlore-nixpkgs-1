From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacswiki snippets: cleanup
Date: Fri, 19 Jul 2024 02:06:37 +0000
Message-ID: <328074.rc1683684595@nixpkgs.nixlore.dev>
In-Reply-To: <328074.rc1682047311@nixpkgs.nixlore.dev>
References: <328074@nixpkgs.nixlore.dev> <328074.rc1682047311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328074#discussion_r1683684595
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -7,6 +7,8 @@ in
>  {
>    inherit (pkgs) emacspeak;
>  
> +  emacswiki = callPackage ./manual-packages/emacswiki { };

Well, a somewhat hacky approach would be create GitHub repos for these snippets, at least the ones we want to keep on Nixpkgs. They can be easily extracted from EmacsWiki github.
