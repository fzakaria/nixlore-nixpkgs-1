From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docfd: add fzf support
Date: Sun, 11 Feb 2024 14:47:15 +0000
Message-ID: <287785.rc1485608450@nixpkgs.nixlore.dev>
In-Reply-To: <287785.patch.7786bf7565c5@nixpkgs.nixlore.dev>
References: <287785@nixpkgs.nixlore.dev> <287785.patch.7786bf7565c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287785#discussion_r1485608450
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docfd/package.nix b/pkgs/by-name/do/docfd/package.nix
> @@ -14,26 +14,24 @@ ocamlPackages.buildDunePackage rec {
> [...]
> -      Recoll but TUI).
> -      Aims to provide a good UX via text editor and PDF viewer integration.
> -      When opening a text file, Docfd opens file at first line of search
> -      result. If PDF, then Docfd opens file at first page of the search
> -      result and starts a text search of the most unique word of the matched
> -      phrase within the same page.
> -      Main intended use case: navigating directories of notes and PDFs.
> +      TUI multiline fuzzy document finder.

Split these changes into it's own commit.
