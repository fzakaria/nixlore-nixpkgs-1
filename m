From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freejoy-configurator-qt: init at 1.7.1b5
Date: Sat, 27 Dec 2025 18:31:10 +0000
Message-ID: <371548.rc2649267578@nixpkgs.nixlore.dev>
In-Reply-To: <371548.patch.bf415d38d0bf@nixpkgs.nixlore.dev>
References: <371548@nixpkgs.nixlore.dev> <371548.patch.bf415d38d0bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371548#discussion_r2649267578
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freejoy-configurator-qt/package.nix b/pkgs/by-name/fr/freejoy-configurator-qt/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/share/pixmaps
> +    cp $src/src/Images/icon.png $out/share/pixmaps/freejoy-configurator.png
> +  '';
> +
> +  meta = {
> +    description = "Graphical utility to configure and set up FreeJoy controllers";
> +    homepage = "https://github.com/FreeJoy-Team/FreeJoyConfiguratorQ";

missing a letter on this url. otherwise looks good
