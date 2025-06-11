From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: enable by default
Date: Wed, 11 Jun 2025 12:18:35 +0000
Message-ID: <415640.rc2139986169@nixpkgs.nixlore.dev>
In-Reply-To: <415640.rc2139962548@nixpkgs.nixlore.dev>
References: <415640@nixpkgs.nixlore.dev> <415640.rc2139962548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415640#discussion_r2139986169
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/README.md b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
> @@ -35,40 +35,6 @@ an attempt of the rewrite.
> [...]
>    standard library
>  
> -## Do's and Don'ts
> -
> -- Do: be as much of a drop-in replacement as possible
> -- Do: fix obvious bugs
> -- Do: improvements that are non-breaking
> -- Don't: change logic in breaking ways even if this would be an improvement

From this cycle I expect that new features are only implemented in `ng`, so this is why I removed the principles since I assume the implementations will diverge. This was different in the previous cycle where I actively rejected new features because I wanted to focus on stabilization of the codebase first.
