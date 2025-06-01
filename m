From: "naggie" <naggie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsnet: init at 0.8.1, nixos/dsnet: init
Date: Sun, 01 Jun 2025 20:53:12 +0000
Message-ID: <408421.rc2119587713@nixpkgs.nixlore.dev>
In-Reply-To: <408421.rc2119410935@nixpkgs.nixlore.dev>
References: <408421@nixpkgs.nixlore.dev> <408421.rc2119410935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408421#discussion_r2119587713
X-GitHub-Login: naggie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dsnet.nix b/nixos/modules/services/networking/dsnet.nix
> @@ -0,0 +1,366 @@
> [...]
> +            "Network": "10.3.148.0/22";
> +            "Network6": "",
> +            "IP": "10.3.148.1";
> +            "IP6": "";
> +            "DNS": "8.8.8.8";
> +            "Networks": ["0.0.0.0/0"];
> +        }
> +      '';

Ah good spot. I knew this but somehow ended up with some ungodly hybrid of nix and json :laughing:
