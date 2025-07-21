From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vmware-horizon-client: 2406 -> 2503, rename to omnissa-horizon-client
Date: Mon, 21 Jul 2025 13:40:51 +0000
Message-ID: <401532.rc2219251199@nixpkgs.nixlore.dev>
In-Reply-To: <401532.patch.29761d49ba4a@nixpkgs.nixlore.dev>
References: <401532@nixpkgs.nixlore.dev> <401532.patch.29761d49ba4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401532#discussion_r2219251199
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
> @@ -116,6 +115,22 @@ let
>            xorg.libXtst
>            zlib
>  
> +          # c.f. https://github.com/NixOS/nixpkgs/pull/418543

It's a shame we have to maintain this here, but at least there's precedent, and there doesn't seem to be an appetite to do it globally (https://github.com/NixOS/nixpkgs/pull/396195).

Hopefully this won't stick around for too long.
