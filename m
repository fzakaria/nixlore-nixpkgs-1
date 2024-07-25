From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-alerts: init at 0.6.0
Date: Thu, 25 Jul 2024 04:30:11 +0000
Message-ID: <329812.rc1690781249@nixpkgs.nixlore.dev>
In-Reply-To: <329812@nixpkgs.nixlore.dev>
References: <329812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329812#discussion_r1690781249
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-alerts/default.nix b/pkgs/tools/text/mdbook-alerts/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lambdalisue";
> +    repo = "rs-mdbook-alerts";
> +    rev = "v${version}";
> +    hash = "sha256-LKNEI4dPXQwa+7JqLXpFZeKaQSSS5DFdeGuxEGNgPCU=";
> +  };
> +
> +  cargoSha256 = "sha256-oycBTCjC58cO9q+eeO1nFGZGKdp6Bilgs8aFHW/4gXs=";

```suggestion
  cargoHash = "sha256-oycBTCjC58cO9q+eeO1nFGZGKdp6Bilgs8aFHW/4gXs=";
```
