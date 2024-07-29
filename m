From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mailpit: init
Date: Mon, 29 Jul 2024 13:22:11 +0000
Message-ID: <329657.rc1695230989@nixpkgs.nixlore.dev>
In-Reply-To: <329657.rc1692945765@nixpkgs.nixlore.dev>
References: <329657@nixpkgs.nixlore.dev> <329657.rc1692945765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329657#discussion_r1695230989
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

Can be resolved, this PR now updates mailpit and thus `--database` can be used.
