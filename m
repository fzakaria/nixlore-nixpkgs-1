From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kapitano: init at 1.1.2
Date: Mon, 16 Jun 2025 16:43:00 +0000
Message-ID: <417133.rc2150435163@nixpkgs.nixlore.dev>
In-Reply-To: <417133.rc2150225054@nixpkgs.nixlore.dev>
References: <417133@nixpkgs.nixlore.dev> <417133.rc2150225054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417133#discussion_r2150435163
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kapitano/package.nix b/pkgs/by-name/ka/kapitano/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    for svg in $out/share/icons/hicolor/*/apps/page.codeberg.zynequ.Kapitano*.svg; do
> +          if [ -f "$svg" ]; then
> +            rm "$svg"
> +            echo "Removed SVG icon: $svg"
> +          fi
> +        done
> +        ${gtk4}/bin/gtk4-update-icon-cache -f -t $out/share/icons/hicolor
> +  '';

Please ask upstream to provide a real svg icon
