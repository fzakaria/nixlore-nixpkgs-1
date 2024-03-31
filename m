From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmenu: init at 1.2.0
Date: Sun, 31 Mar 2024 16:25:15 +0000
Message-ID: <300096.rc1545729693@nixpkgs.nixlore.dev>
In-Reply-To: <300096.rc1545505651@nixpkgs.nixlore.dev>
References: <300096@nixpkgs.nixlore.dev> <300096.rc1545505651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300096#discussion_r1545729693
X-GitHub-Login: GrimmTheShrimp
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

good catch, fixed
