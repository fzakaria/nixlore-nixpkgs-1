From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stripzip-rs: init at 0.0.2, canonicalize-jars-hook: use stripzip-rs, canonicalize-jar: remove
Date: Mon, 11 Mar 2024 14:56:34 +0000
Message-ID: <286805.rc1519865394@nixpkgs.nixlore.dev>
In-Reply-To: <286805.patch.ee881b870911@nixpkgs.nixlore.dev>
References: <286805@nixpkgs.nixlore.dev> <286805.patch.ee881b870911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286805#discussion_r1519865394
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stripzip-rs/package.nix b/pkgs/by-name/st/stripzip-rs/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +    hash = "sha256-uCHpnvbqFCs3g1ENxEwKspRuTH99QJGimZSo2XPiJGQ=";
> +  };
> +
> +  cargoHash = "sha256-H/oKxRVpX5SIkGpQ0IKkVHpjLXRmGCUuNp9v+wjKQq8=";
> +
> +  meta = {
> +    description = "A tool which removes metadata and unnecessary entries from ZIP archives.";
> +    homepage = "https://github.com/TomaSajt/stripzip-rs";

Nice! But why use this over KittyHawk/stripzip? Perhaps that reasoning could also be in stripzip-rs's README.
