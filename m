From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mail/dovecot2: re-introduce extra settings and rename `sieveScripts`
Date: Thu, 25 Jan 2024 16:16:04 +0000
Message-ID: <281001.rc1466610126@nixpkgs.nixlore.dev>
In-Reply-To: <281001.rc1465748479@nixpkgs.nixlore.dev>
References: <281001@nixpkgs.nixlore.dev> <281001.rc1465748479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281001#discussion_r1466610126
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -4,14 +4,67 @@ let
>    inherit (lib) any attrValues concatMapStringsSep concatStrings
>      concatStringsSep flatten imap1 isList literalExpression mapAttrsToList
>      mkEnableOption mkIf mkOption mkRemovedOptionModule optional optionalAttrs
> -    optionalString singleton types;
> +    optionalString singleton types mkRenamedOptionModule nameValuePair
> +    mapAttrs' listToAttrs match filter;

Fixed.
