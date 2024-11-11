From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playit: init at 0.15.26
Date: Mon, 11 Nov 2024 03:23:45 +0000
Message-ID: <294103.rc1835909230@nixpkgs.nixlore.dev>
In-Reply-To: <294103.rc1559288878@nixpkgs.nixlore.dev>
References: <294103@nixpkgs.nixlore.dev> <294103.rc1559288878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294103#discussion_r1835909230
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playit/package.nix b/pkgs/by-name/pl/playit/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  cargoHash = "sha256-PMaDU/6Y/t78uJ98qKGc+4WDX18SPN8PwLZqOqYW4yo=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];
> +
> +  doCheck = false;

Still, please either remove it or write reason in comment:
```suggestion
  doCheck = false; # Whatever reason
```
