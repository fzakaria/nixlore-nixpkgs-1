From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kakounePlugins.hop-kak: init at 0.2.0
Date: Sat, 27 Jul 2024 05:09:45 +0000
Message-ID: <328538.rc1693830387@nixpkgs.nixlore.dev>
In-Reply-To: <328538.patch.1d4821cd659b@nixpkgs.nixlore.dev>
References: <328538@nixpkgs.nixlore.dev> <328538.patch.1d4821cd659b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328538#discussion_r1693830387
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/overrides.nix b/pkgs/applications/editors/kakoune/plugins/overrides.nix
> @@ -131,6 +132,41 @@ declare-option -hidden str ansi_filter %{'"$out"'/bin/kak-ansi-filter}
> [...]
> +      git
> +    ];
> +
> +    cargoHash = "sha256-EjSj/+BysGwJBxK6Ccg2+pXHdB2Lg3dxIURRsSVTHVY=";
> +
> +    postInstall = ''
> +    mkdir -p $out/share/kak/bin
> +    mv $out/bin/hop-kak $out/share/kak/bin/

Nit: indent.

```suggestion
      mkdir -p $out/share/kak/bin
      mv $out/bin/hop-kak $out/share/kak/bin/
```
