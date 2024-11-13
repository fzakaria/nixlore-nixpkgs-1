From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panda3ds: init at 0.8.0-unstable-2024-11-12
Date: Wed, 13 Nov 2024 23:15:28 +0000
Message-ID: <355669.rc1841308989@nixpkgs.nixlore.dev>
In-Reply-To: <355669.patch.31eae88e3634@nixpkgs.nixlore.dev>
References: <355669@nixpkgs.nixlore.dev> <355669.patch.31eae88e3634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355669#discussion_r1841308989
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/panda3ds/package.nix b/pkgs/by-name/pa/panda3ds/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +  wayland,
> +  # misc. rt dep:
> +  pulseaudio,
> +
> +  # msc. de-vendored deps
> +  boost,
> +  discord-rpc,
> +  rapidjson, # required transitive: discord-rpc dependency

Is this not propagated automatically? That's annoying.
