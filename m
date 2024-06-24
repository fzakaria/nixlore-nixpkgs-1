From: "CherryKitten" <CherryKitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openpgp-ca: init at 0.13.1
Date: Mon, 24 Jun 2024 18:51:40 +0000
Message-ID: <320522.rc1651480552@nixpkgs.nixlore.dev>
In-Reply-To: <320522.rc1650951916@nixpkgs.nixlore.dev>
References: <320522@nixpkgs.nixlore.dev> <320522.rc1650951916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320522#discussion_r1651480552
X-GitHub-Login: CherryKitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openpgp-ca/package.nix b/pkgs/by-name/op/openpgp-ca/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +    sqlite
> +    pcsclite
> +    nettle
> +  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Security SystemConfiguration ]);

thank you! fixed!
