From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nemo-seahorse: init at 6.4.0
Date: Tue, 16 Sep 2025 12:57:40 +0000
Message-ID: <381413.rc2352425383@nixpkgs.nixlore.dev>
In-Reply-To: <381413.patch.0e1026474f2d@nixpkgs.nixlore.dev>
References: <381413@nixpkgs.nixlore.dev> <381413.patch.0e1026474f2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381413#discussion_r2352425383
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nemo-seahorse/package.nix b/pkgs/by-name/ne/nemo-seahorse/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    gcr
> +    libnotify
> +    gnupg
> +  ];
> +
> +  PKG_CONFIG_LIBNEMO_EXTENSION_EXTENSIONDIR = "${placeholder "out"}/${nemo.extensiondir}";
> +
> +  passthru.updateScript = nix-update-script { };

The nemo-extensions repo sometime tag weird tags so we cannot really use nix-update-script here, https://github.com/NixOS/nixpkgs/pull/443344.
