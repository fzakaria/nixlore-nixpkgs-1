From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsnet: init at 0.8.1, nixos/dsnet: init
Date: Sun, 01 Jun 2025 21:08:13 +0000
Message-ID: <408421.rc2119593064@nixpkgs.nixlore.dev>
In-Reply-To: <408421.patch.eb01e02bd5c9@nixpkgs.nixlore.dev>
References: <408421@nixpkgs.nixlore.dev> <408421.patch.eb01e02bd5c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408421#discussion_r2119593064
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dsnet.nix b/nixos/modules/services/networking/dsnet.nix
> @@ -0,0 +1,366 @@
> [...]
> +            Network = "10.3.148.0/22";
> +            Network6 = "",
> +            IP = "10.3.148.1";
> +            IP6 = "";
> +            DNS ="8.8.8.8";
> +            Networks = ["0.0.0.0/0"];
> +        }
> +      '';

You can leave this attrset as it is, no need to turn it into a string and use `lib.literalExpression`.
