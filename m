From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panda3ds: init at 0.8.0-unstable-2024-11-12
Date: Fri, 15 Nov 2024 10:46:50 +0000
Message-ID: <355669.rc1843579368@nixpkgs.nixlore.dev>
In-Reply-To: <355669.rc1841308989@nixpkgs.nixlore.dev>
References: <355669@nixpkgs.nixlore.dev> <355669.rc1841308989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355669#discussion_r1843579368
X-GitHub-Login: griffi-gh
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

(should be, i added it for the vendored discord-rpc before i removed it)
