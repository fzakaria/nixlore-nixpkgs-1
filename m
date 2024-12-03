From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fishPlugins: init multiple fish shell plugins
Date: Tue, 03 Dec 2024 07:36:05 +0000
Message-ID: <361183.rc1867186459@nixpkgs.nixlore.dev>
In-Reply-To: <361183.patch.dc2c4a939f00@nixpkgs.nixlore.dev>
References: <361183@nixpkgs.nixlore.dev> <361183.patch.dc2c4a939f00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361183#discussion_r1867186459
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/editor-updater.nix b/pkgs/shells/fish/plugins/editor-updater.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "dudeofawesome";
> +    repo = "fish-plugin-editor-updater";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-B7Ze0a5Zp+5JVsQUOv97mKHh5wiv3ejsDhJMrK7YOx4=";
> +  };
> +
> +  meta = {
> +    description = "Fish shell plugin to set your EDITOR if you're in an IDE's integrated terminal";

```suggestion
    description = "Fish shell plugin to set EDITOR in an IDE's integrated terminal";
```
