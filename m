From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctrld: init at 1.3.3
Date: Wed, 17 Jan 2024 12:26:08 +0000
Message-ID: <275730.rc1455432321@nixpkgs.nixlore.dev>
In-Reply-To: <275730.rc1454230201@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev> <275730.rc1454230201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730#discussion_r1455432321
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ctrld.nix b/nixos/modules/services/networking/ctrld.nix
> @@ -0,0 +1,79 @@
> [...]
> +            bootstrap_ip = "76.76.2.11";
> +            endpoint = "p2.freedns.controld.com";
> +            name = "Control D - No Ads";
> +            timeout = 3000;
> +            type = "doq";
> +          };
> +        };
> +      };

I think an empty config would be ideal in this case. I saw that NextDNS uses an empty config so I think it should be like this.

Edit: Done.
