From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gb-studio: init at 3.1.0
Date: Sun, 28 Jul 2024 22:42:49 +0000
Message-ID: <268959.rc1694351455@nixpkgs.nixlore.dev>
In-Reply-To: <268959.rc1659865485@nixpkgs.nixlore.dev>
References: <268959@nixpkgs.nixlore.dev> <268959.rc1659865485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268959#discussion_r1694351455
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gb-studio/default.nix b/pkgs/development/tools/gb-studio/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      startupNotify = true;
> +      categories = [ "GNOME" "GTK" "Utility" ];
> +    };
> +    # bash
> +  in ''
> +    mv "$out/bin/${pname}-${version}" "$out/bin/${pname}"
> +    mkdir -p $out/share/applications
> +    cp ${desktopItem}/share/applications/*.desktop $out/share/applications

missed the earlier comment, oops
