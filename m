From: "senseab" <senseab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crproxy: init module crproxy
Date: Mon, 30 Dec 2024 09:11:37 +0000
Message-ID: <356098.rc1899399565@nixpkgs.nixlore.dev>
In-Reply-To: <356098.patch.e4e88dfeaf43@nixpkgs.nixlore.dev>
References: <356098@nixpkgs.nixlore.dev> <356098.patch.e4e88dfeaf43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356098#discussion_r1899399565
X-GitHub-Login: senseab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crproxy.nix b/nixos/modules/services/networking/crproxy.nix
> @@ -0,0 +1,166 @@
> [...]
> +      type = types.bool;
> +      description = "Behind the reverse proxy";
> +    };
> +
> +    userpass = mkOption {
> +      default = [ ];
> +      example = literalExpression ''
> +        [ "user@pwd@host" ]

should be `[ "user:pwd@host"]`
