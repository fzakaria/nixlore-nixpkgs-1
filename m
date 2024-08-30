From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 2
Date: Fri, 30 Aug 2024 00:04:53 +0000
Message-ID: <335618.rc1737522805@nixpkgs.nixlore.dev>
In-Reply-To: <335618.r2270429807@nixpkgs.nixlore.dev>
References: <335618@nixpkgs.nixlore.dev> <335618.r2270429807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335618#discussion_r1737522805
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
> @@ -1,22 +1,19 @@
> [...]
> -
>  let
>    cfg = config.services.kresd;
>  
>    # Convert systemd-style address specification to kresd config line(s).
>    # On Nix level we don't attempt to precisely validate the address specifications.
> -  # The optional IPv6 scope spec comes *after* port, perhaps surprisingly.
> +  # The lib.optional IPv6 scope spec comes *after* port, perhaps surprisingly.

revert
