From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-wot: init at 0.11.0
Date: Wed, 22 May 2024 13:27:23 +0000
Message-ID: <313490.rc1609956141@nixpkgs.nixlore.dev>
In-Reply-To: <313490.rc1609925152@nixpkgs.nixlore.dev>
References: <313490@nixpkgs.nixlore.dev> <313490.rc1609925152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313490#discussion_r1609956141
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    nettle
> +    openssl
> +    sqlite
> +  ];
> +
> +  buildFeatures = [ "sequoia-openpgp/default" ];
> +
> +  nativeCheckInputs = [ gnupg ];

updated ^_^
