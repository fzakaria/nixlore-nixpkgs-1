From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: update nextcloud version in example
Date: Sat, 08 Mar 2025 12:29:54 +0000
Message-ID: <387933.rc1986069083@nixpkgs.nixlore.dev>
In-Reply-To: <387933.rc1985256689@nixpkgs.nixlore.dev>
References: <387933@nixpkgs.nixlore.dev> <387933.rc1985256689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387933#discussion_r1986069083
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -309,7 +309,7 @@ in {
>        '';
>        example = literalExpression ''
>          {
> -          inherit (pkgs.nextcloud25Packages.apps) mail calendar contact;
> +          inherit (pkgs.nextcloud31Packages.apps) mail calendar contact;

Sorry, forgot this one. I do think that we are making an overly long attribute which doesn't really help. Maybe we should make an extra option to choose bundled apps.

> Everything in `passthru` should be available as attri from the drv itself fwiw.

I guess that's an restriction turned on in ofborg? I did see some people adding passthru in some places, but didn't investigate.
