From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Tue, 09 Sep 2025 20:28:09 +0000
Message-ID: <406847.rc2334696366@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2330861830@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2330861830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2334696366
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ente.nix b/nixos/modules/services/web-apps/ente.nix
> @@ -0,0 +1,362 @@
> [...]
> +                type = types.str;
> +                description = "The database name";
> +              };
> +
> +              user = mkOption {
> +                type = types.str;
> +                description = "The database user";
> +              };

I don't think it has much utility apart from being a suggested name. I tend to look at the option search whenever I need to create a database. But yeah, it doesn't have any functional benefit apart from that.
