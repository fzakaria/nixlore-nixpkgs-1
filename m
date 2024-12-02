From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fishPlugins: init multiple fish shell plugins
Date: Mon, 02 Dec 2024 19:44:15 +0000
Message-ID: <361183.rc1866513531@nixpkgs.nixlore.dev>
In-Reply-To: <361183.patch.dc2c4a939f00@nixpkgs.nixlore.dev>
References: <361183@nixpkgs.nixlore.dev> <361183.patch.dc2c4a939f00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361183#discussion_r1866513531
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/editor-updater.nix b/pkgs/shells/fish/plugins/editor-updater.nix
> @@ -0,0 +1,20 @@
> [...]
> +    owner = "dudeofawesome";
> +    repo = "fish-plugin-editor-updater";
> +    rev = "v${version}";
> +    hash = "sha256-B7Ze0a5Zp+5JVsQUOv97mKHh5wiv3ejsDhJMrK7YOx4=";
> +  };
> +
> +  meta = with lib; {
> +    description = "A Fish shell plugin to set your EDITOR if you're in a IDE's integrated terminal.";

See `pkgs/README.md` for style requirements in `meta.description`. This extends to all other plugins.
```suggestion
    description = "Fish shell plugin to set your EDITOR if you're in an IDE's integrated terminal";
```
