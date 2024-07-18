From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacswiki snippets: cleanup
Date: Thu, 18 Jul 2024 03:20:47 +0000
Message-ID: <328074.rc1682047311@nixpkgs.nixlore.dev>
In-Reply-To: <328074@nixpkgs.nixlore.dev>
References: <328074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328074#discussion_r1682047311
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -7,6 +7,8 @@ in
>  {
>    inherit (pkgs) emacspeak;
>  
> +  emacswiki = callPackage ./manual-packages/emacswiki { };

What is the motivation/benefit of adding `emacswiki`?

One disadvantage is that one package, e.g., `yes-no`, may remains the same even if its version changes.
