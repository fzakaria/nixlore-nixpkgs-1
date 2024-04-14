From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-infra jitsi prep
Date: Sun, 14 Apr 2024 19:38:11 +0000
Message-ID: <297809.rc1564891389@nixpkgs.nixlore.dev>
In-Reply-To: <297809.patch.812c2fcf47f9@nixpkgs.nixlore.dev>
References: <297809@nixpkgs.nixlore.dev> <297809.patch.812c2fcf47f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297809#discussion_r1564891389
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -205,7 +218,16 @@ in
>          tls = mkDefault true;
>          websocket = mkDefault true;
>        };
> -      muc = [
> +      # the piece of code bellow looks at the domain name of the attrs in the list and updates the attrs if the domain name matches.

typo: below
