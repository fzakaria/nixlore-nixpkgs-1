From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worldpainter: init at 2.23.2
Date: Thu, 24 Oct 2024 07:39:48 +0000
Message-ID: <323644.rc1814435752@nixpkgs.nixlore.dev>
In-Reply-To: <323644.patch.e14a65219276@nixpkgs.nixlore.dev>
References: <323644@nixpkgs.nixlore.dev> <323644.patch.e14a65219276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323644#discussion_r1814435752
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/worldpainter/package.nix b/pkgs/by-name/wo/worldpainter/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    echo "Exec=$out/worldpainter" >> $out/share/applications/worldpainter.desktop
> +    echo "Icon=$out/share/pixmaps/worldpainter.png" >> $out/share/applications/worldpainter.desktop
> +    '';
> +
> +  postPatch = ''
> +    sed -i '2s|^|PATH="${jre}/bin":$PATH|' worldpainter
> +    sed -i '2s|^|PATH="${jre}/bin":$PATH|' wpscript
> +

```suggestion
```
