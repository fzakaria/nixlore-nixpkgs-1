From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add unrar license and use
Date: Wed, 11 Sep 2024 10:19:29 +0000
Message-ID: <341115.rc1753943290@nixpkgs.nixlore.dev>
In-Reply-To: <341115.patch.1009145c3037@nixpkgs.nixlore.dev>
References: <341115@nixpkgs.nixlore.dev> <341115.patch.1009145c3037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341115#discussion_r1753943290
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -197,7 +197,7 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      changelog = "https://github.com/kovidgoyal/calibre/releases/tag/v${finalAttrs.version}";
>      license = if unrarSupport
> -              then lib.licenses.unfreeRedistributable
> +              then lib.licenses.unrar
>                else lib.licenses.gpl3Plus;

I know you're just changing the license to use the new `unrar` one, but shouldn't this be similar to the other cases and be a list of licenses (i.e: be _both_ GPL3+ and optionally unrar)?
