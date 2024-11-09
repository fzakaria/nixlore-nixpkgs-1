From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-panel-spacer-extended: init at 1.9.0
Date: Sat, 09 Nov 2024 14:17:07 +0000
Message-ID: <335447.rc1835404927@nixpkgs.nixlore.dev>
In-Reply-To: <335447.patch.7578f3833bf6@nixpkgs.nixlore.dev>
References: <335447@nixpkgs.nixlore.dev> <335447.patch.7578f3833bf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335447#discussion_r1835404927
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasma-panel-spacer-extended/package.nix b/pkgs/by-name/pl/plasma-panel-spacer-extended/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  propagatedUserEnvPkgs = [ glib ];
> +
> +  dontWrapQtApps = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Spacer with Mouse gestures for the KDE Plasma Panel featuring Latte Dock/Gnome/Unity drag window gesture. Run any shortcut, command, application or URL/file with up to ten configurable mouse actions";

```suggestion
    description = "Spacer with mouse gestures for the KDE Plasma Panel";
```
