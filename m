From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] euphonica: init at 0.94.1-alpha
Date: Fri, 27 Jun 2025 04:26:02 +0000
Message-ID: <420363.rc2170745035@nixpkgs.nixlore.dev>
In-Reply-To: <420363.rc2170688005@nixpkgs.nixlore.dev>
References: <420363@nixpkgs.nixlore.dev> <420363.rc2170688005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420363#discussion_r2170745035
X-GitHub-Login: Aleksanaa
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

https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes

> Not start with the definite or an indefinite article.
