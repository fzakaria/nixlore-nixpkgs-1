From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 16:48:10 +0000
Message-ID: <355785.rc1842575249@nixpkgs.nixlore.dev>
In-Reply-To: <355785.patch.dbfde9db1c4f@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.patch.dbfde9db1c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842575249
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/package.nix b/pkgs/by-name/po/porn-vault/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +        ]
> +      }"
> +  '';
> +
> +  meta = {
> +    description = "Porn-Vault is a self hosted organizer for adult videos and imagery.";
> +    homepage = "https://gitlab.com/porn-vault/porn-vault";
> +    license = lib.licenses.gpl3;

gpl3 is deprecated and ambiguous: use either gpl3Only or gpl3Plus - if it's not explicitly "or later" then go with gpl3Only
