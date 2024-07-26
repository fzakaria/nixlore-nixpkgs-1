From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mailpit: init
Date: Fri, 26 Jul 2024 13:30:58 +0000
Message-ID: <329657.rc1693066859@nixpkgs.nixlore.dev>
In-Reply-To: <329657.rc1692945765@nixpkgs.nixlore.dev>
References: <329657@nixpkgs.nixlore.dev> <329657.rc1692945765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329657#discussion_r1693066859
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailpit.nix b/nixos/modules/services/mail/mailpit.nix
> @@ -0,0 +1,103 @@
> [...]
> +          types.oneOf [
> +            types.str
> +            types.int
> +            types.bool
> +          ]
> +        );
> +        options = {
> +          db-file = mkOption {

FYI I already opened https://github.com/NixOS/nixpkgs/pull/324302 for automatic update PRs via @r-ryantm 
Still waiting to get it merged.

Btw I also initiated that the mailpit documentation shows the version in which specific options were added. See https://github.com/axllent/mailpit/issues/328 for more info.
