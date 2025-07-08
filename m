From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.coinbase-advanced-py: init at 1.8.2
Date: Tue, 08 Jul 2025 14:27:52 +0000
Message-ID: <423387.rc2192686133@nixpkgs.nixlore.dev>
In-Reply-To: <423387.rc2192191527@nixpkgs.nixlore.dev>
References: <423387@nixpkgs.nixlore.dev> <423387.rc2192191527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423387#discussion_r2192686133
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -933,7 +933,8 @@
>        ];
>      "coinbase" =
>        ps: with ps; [
> -      ]; # missing inputs: coinbase coinbase-advanced-py
> +        coinbase-advanced-py
> +      ]; # missing inputs: coinbase

No. The `coinbase` package provides V2 API support, which was removed. I'm removing that upstream: https://github.com/home-assistant/core/pull/148387
