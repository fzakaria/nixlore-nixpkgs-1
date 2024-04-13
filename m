From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg-terminal-exec: init module
Date: Sat, 13 Apr 2024 13:10:26 +0000
Message-ID: <303225.rc1564018196@nixpkgs.nixlore.dev>
In-Reply-To: <303225.patch.04a7f3c37157@nixpkgs.nixlore.dev>
References: <303225@nixpkgs.nixlore.dev> <303225.patch.04a7f3c37157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303225#discussion_r1564018196
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/terminal-exec.nix b/nixos/modules/config/xdg/terminal-exec.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +          To define your current desktop environment, run `echo $XDG_CURRENT_DESKTOP`.
> +
> +          The default value is used when the desktop environment is not found in the configuration.
> +        '';
> +        example = {
> +          default = [ "kitty.desktop" ];
> +          GNOME = [ "com.raggesilver.BlackBox.desktop" ];

```suggestion
          default = [ "kitty.desktop" ];
          GNOME = [ "com.raggesilver.BlackBox.desktop" "org.gnome.Terminal.desktop" ];
```

an example of multiple terminals is probably good
