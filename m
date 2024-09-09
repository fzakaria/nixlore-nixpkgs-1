From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airgorah: init at 0.7.3
Date: Mon, 09 Sep 2024 18:57:23 +0000
Message-ID: <340720.rc1750770096@nixpkgs.nixlore.dev>
In-Reply-To: <340720.patch.12d52cd3e0be@nixpkgs.nixlore.dev>
References: <340720@nixpkgs.nixlore.dev> <340720.patch.12d52cd3e0be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340720#discussion_r1750770096
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airgorah/package.nix b/pkgs/by-name/ai/airgorah/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  buildInputs = [
> +    glib
> +    pango
> +    gdk-pixbuf
> +    graphene
> +    gtk4
> +  ];
> +

```suggestion

  postInstall = ''
    install -Dm644 icons/app_icon.png $out/share/icons/hicolor/1024x1024/apps/airgorah.png
  '';

```
