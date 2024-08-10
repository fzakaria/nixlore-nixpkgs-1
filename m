From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.reflex: init at 0.5.9
Date: Sat, 10 Aug 2024 02:16:34 +0000
Message-ID: <333337.rc1712486306@nixpkgs.nixlore.dev>
In-Reply-To: <333337.patch.6dce5aafd355@nixpkgs.nixlore.dev>
References: <333337@nixpkgs.nixlore.dev> <333337.patch.6dce5aafd355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333337#discussion_r1712486306
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy-file/default.nix b/pkgs/development/python-modules/sqlalchemy-file/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jowilf";
> +    repo = "sqlalchemy-file";
> +    rev = version;
> +    hash = "sha256-gtW7YA/rQ48tnqPdypMnSqqtwb90nhAkiQNhgEr1M3I=";
> +  };
> +
> +  nativeBuildInputs = [ hatchling ];

```suggestion
  build-system = [ hatchling ];
```
