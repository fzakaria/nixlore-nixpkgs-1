From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: init
Date: Thu, 02 Jan 2025 01:49:04 +0000
Message-ID: <369415.rc1900496307@nixpkgs.nixlore.dev>
In-Reply-To: <369415.patch.c772c5333bec@nixpkgs.nixlore.dev>
References: <369415@nixpkgs.nixlore.dev> <369415.patch.c772c5333bec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369415#discussion_r1900496307
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      description,
> +      initConfig,
> +      updateUrl,
> +    }:
> +    fetchurl {
> +      inherit hash url;
> +      name = "${pname}-${version}.wasm";
> +      meta.description = description;

Will these packages have no maintainers? I suggest to add yourself :pray:
