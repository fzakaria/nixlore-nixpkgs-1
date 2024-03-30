From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmenu: init at 1.2.0
Date: Sat, 30 Mar 2024 22:30:17 +0000
Message-ID: <300096.rc1545505651@nixpkgs.nixlore.dev>
In-Reply-To: <300096.patch.a5639cb6a870@nixpkgs.nixlore.dev>
References: <300096@nixpkgs.nixlore.dev> <300096.patch.a5639cb6a870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300096#discussion_r1545505651
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmenu/package.nix b/pkgs/by-name/rm/rmenu/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    sed -i "s@~\/\.config\/rmenu\/themes@$out\/themes@g" $out/etc/xdg/rmenu/config.yaml
> +    sed -i "s@~\/\.config\/rmenu@$out\/plugins@g" $out/etc/xdg/rmenu/config.yaml
> +    ln -sf  $out/themes/dark.css $out/etc/xdg/rmenu/style.css
> +  '';
> +
> +  meta = {
> +    changelog = "https://github.com/imgurbot12/rmenu/commits/master/";
> +    description = "Another customizable Application-Launcher written in Rust ";

I don't think you meant to end this with a space.
