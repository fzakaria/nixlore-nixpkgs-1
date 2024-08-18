From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lug-helper: init at 2.18
Date: Sun, 18 Aug 2024 16:27:55 +0000
Message-ID: <331526.rc1721013120@nixpkgs.nixlore.dev>
In-Reply-To: <331526.patch.1a3888a088a0@nixpkgs.nixlore.dev>
References: <331526@nixpkgs.nixlore.dev> <331526.patch.1a3888a088a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331526#discussion_r1721013120
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lug-helper/package.nix b/pkgs/by-name/lu/lug-helper/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      categories = [ "Utility" ];
> +      mimeTypes = [ "application/x-lug-helper" ];
> +    })
> +  ];
> +
> +  postInstall = ''
> +    install -Dm755 lug-helper.sh $out/bin/lug-helper
> +    install -Dm644 lug-logo.png $out/share/pixmaps/lug-helper.png

```suggestion
    install -Dm644 lug-logo.png $out/share/pixmaps/lug-logo.png
```
