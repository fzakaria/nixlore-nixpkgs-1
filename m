From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edrawmax{-cn}: init at 14.0.0
Date: Mon, 25 Nov 2024 20:38:02 +0000
Message-ID: <356519.rc1857316093@nixpkgs.nixlore.dev>
In-Reply-To: <356519.patch.248e05ba2257@nixpkgs.nixlore.dev>
References: <356519@nixpkgs.nixlore.dev> <356519.patch.248e05ba2257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356519#discussion_r1857316093
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/edrawmax/default.nix b/pkgs/applications/graphics/edrawmax/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +  dontWrapQtApps = true;
> +
> +  runtimeDependencies = map lib.getLib ([
> +    cups
> +    pango
> +    freetype
> +    gcc-unwrapped.lib

I think stdenv.cc.cc.lib is preferred, but I am not sure.
