From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mailpit: init
Date: Fri, 26 Jul 2024 12:16:54 +0000
Message-ID: <329657.rc1692980498@nixpkgs.nixlore.dev>
In-Reply-To: <329657.rc1692945765@nixpkgs.nixlore.dev>
References: <329657@nixpkgs.nixlore.dev> <329657.rc1692945765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329657#discussion_r1692980498
X-GitHub-Login: Ma27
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

Oof I already wondered why how I came up with `database` while hacking on that module 🤦 
I guess I'll do an update of the software then, thanks for catching this.
