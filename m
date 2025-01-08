From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] color-scheme-generator: init at 0.9.2.1
Date: Wed, 08 Jan 2025 10:30:51 +0000
Message-ID: <367239.rc1906965928@nixpkgs.nixlore.dev>
In-Reply-To: <367239.rc1894995320@nixpkgs.nixlore.dev>
References: <367239@nixpkgs.nixlore.dev> <367239.rc1894995320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367239#discussion_r1906965928
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/color-scheme-generator/package.nix b/pkgs/by-name/co/color-scheme-generator/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    openssl
> +    sqlite
> +  ];
> +
> +  env = {
> +    OPENSSL_NO_VENDOR = 1;
> +  };
> +

The git updater doesn't update cargoHash. Probably nix-update-script would be better.
