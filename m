From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: enable by default
Date: Wed, 11 Jun 2025 12:05:20 +0000
Message-ID: <415640.rc2139962548@nixpkgs.nixlore.dev>
In-Reply-To: <415640.patch.3c0a57d172fb@nixpkgs.nixlore.dev>
References: <415640@nixpkgs.nixlore.dev> <415640.patch.3c0a57d172fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415640#discussion_r2139962548
X-GitHub-Login: emilazy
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

Do you intend to keep to these principles during the release cycle they co‐exist in? If so, I think we should leave this in. Otherwise LGTM as long as we’re prepared to revert if something major comes up.
