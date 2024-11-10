From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-panel-spacer-extended: init at 1.9.0
Date: Sun, 10 Nov 2024 01:24:25 +0000
Message-ID: <335447.rc1835558000@nixpkgs.nixlore.dev>
In-Reply-To: <335447.rc1835404927@nixpkgs.nixlore.dev>
References: <335447@nixpkgs.nixlore.dev> <335447.rc1835404927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335447#discussion_r1835558000
X-GitHub-Login: HeitorAugustoLN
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

That is better. Updated it.
