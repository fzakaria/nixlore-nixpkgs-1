From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switcheroo: init at 2.0.1
Date: Sun, 21 Jan 2024 10:16:42 +0000
Message-ID: <282067.rc1460793517@nixpkgs.nixlore.dev>
In-Reply-To: <282067.rc1459866495@nixpkgs.nixlore.dev>
References: <282067@nixpkgs.nixlore.dev> <282067.rc1459866495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282067#discussion_r1460793517
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switcheroo/package.nix b/pkgs/by-name/sw/switcheroo/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    glib
> +    gtk4
> +    libadwaita
> +  ];
> +
> +  meta = with lib; {
> +    changelog = "https://gitlab.com/adhami3310/Switcheroo/-/releases/v${finalAttrs.version}";
> +    description = "Convert and manipulate images";

I agree. I took the original one from the GNOME Circle description.

I might drop the `GNOME Circle` bit, let me look at what the other GNOME Circle apps do.
