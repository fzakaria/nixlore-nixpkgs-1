From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nemo-seahorse: init at 6.4.0
Date: Sat, 15 Feb 2025 13:08:56 +0000
Message-ID: <381413.rc1957115187@nixpkgs.nixlore.dev>
In-Reply-To: <381413.patch.0e1026474f2d@nixpkgs.nixlore.dev>
References: <381413@nixpkgs.nixlore.dev> <381413.patch.0e1026474f2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381413#discussion_r1957115187
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nemo-seahorse/package.nix b/pkgs/by-name/ne/nemo-seahorse/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    glib
> +    gtk3
> +    nemo
> +    gpgme
> +  ];
> +
> +  PKG_CONFIG_LIBNEMO_EXTENSION_EXTENSIONDIR = "${placeholder "out"}/${nemo.extensiondir}";
> +

```suggestion
  passthru.updateScript = nix-update-script {};
```
