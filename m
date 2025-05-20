From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Tue, 20 May 2025 20:28:37 +0000
Message-ID: <406847.rc2098815876@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2097513358@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2097513358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2098815876
X-GitHub-Login: oddlama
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

These are all domains that a user will have choose themselves, so I'm not sure how to add sensible defaults here. I'm personally using photos.example.com, api.photos.example.com, cast.photos.example.com and albums.photos.example.com, but there will be many different equally valid nested or non-nested options i presume..
