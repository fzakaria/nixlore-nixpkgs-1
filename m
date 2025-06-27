From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] euphonica: init at 0.94.1-alpha
Date: Fri, 27 Jun 2025 03:40:36 +0000
Message-ID: <420363.rc2170688005@nixpkgs.nixlore.dev>
In-Reply-To: <420363.patch.2aaf840753f4@nixpkgs.nixlore.dev>
References: <420363@nixpkgs.nixlore.dev> <420363.patch.2aaf840753f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420363#discussion_r2170688005
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/euphonica/package.nix b/pkgs/by-name/eu/euphonica/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    pipewire
> +    sqlite
> +    desktop-file-utils
> +    libxml2
> +  ];
> +
> +  meta = {
> +    description = "An MPD client with delusions of grandeur, made with Rust, GTK and Libadwaita";

This change would not be grammatically correct.
