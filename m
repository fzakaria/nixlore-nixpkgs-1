From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openpace: init at 1.1.3
Date: Wed, 05 Mar 2025 04:50:50 +0000
Message-ID: <386287.rc1980690034@nixpkgs.nixlore.dev>
In-Reply-To: <386287.patch.ab5a7b551861@nixpkgs.nixlore.dev>
References: <386287@nixpkgs.nixlore.dev> <386287.patch.ab5a7b551861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386287#discussion_r1980690034
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openpace/package.nix b/pkgs/by-name/op/openpace/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  buildInputs = [ openssl ];
> +
> +  preConfigure = ''
> +    autoreconf --verbose --install
> +  '';
> +

```suggestion
passthru.updateScript = nix-update-script { };
```
