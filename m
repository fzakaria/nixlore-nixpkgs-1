From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Mon, 08 Sep 2025 17:18:14 +0000
Message-ID: <406847.rc2330868693@nixpkgs.nixlore.dev>
In-Reply-To: <406847.patch.84d7ec6875a4@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.patch.84d7ec6875a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2330868693
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ente.nix b/nixos/modules/services/web-apps/ente.nix
> @@ -0,0 +1,362 @@
> [...]
> +        default = defaultUser;
> +        description = "User under which museum runs.";
> +      };
> +
> +      group = mkOption {
> +        type = types.str;
> +        default = defaultGroup;
> +        description = "Group under which museum runs.";

It would be nice to have a small note here, saying if you change it you'll have to deal with creating a user yourself. It's no biggie though, I know that a lot of other modules don't. Just an optional suggestion.
