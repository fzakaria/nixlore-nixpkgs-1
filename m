From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Tue, 20 May 2025 09:42:20 +0000
Message-ID: <406847.rc2097513358@nixpkgs.nixlore.dev>
In-Reply-To: <406847.patch.84d7ec6875a4@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.patch.84d7ec6875a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2097513358
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ente.nix b/nixos/modules/services/web-apps/ente.nix
> @@ -0,0 +1,355 @@
> [...]
> +        albums = mkOption {
> +          type = types.str;
> +          description = "The domain under which the albums frontend will be served.";
> +        };
> +
> +        photos = mkOption {
> +          type = types.str;
> +          description = "The domain under which the photos frontend will be served.";

Might be a good idea to add defaults for these
