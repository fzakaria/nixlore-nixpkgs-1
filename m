From: "macaquinyho" <macaquinyho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.huawei_solar: init at 1.4.1
Date: Sun, 01 Dec 2024 23:14:27 +0000
Message-ID: <360835.rc1865049347@nixpkgs.nixlore.dev>
In-Reply-To: <360835.rc1865009921@nixpkgs.nixlore.dev>
References: <360835@nixpkgs.nixlore.dev> <360835.rc1865009921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360835#discussion_r1865049347
X-GitHub-Login: macaquinyho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/huawei-solar/default.nix b/pkgs/development/python-modules/huawei-solar/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +            rev = "refs/tags/v${version}";
> +            hash = "sha256-ScqxDO0hif8p3C6+vvm7FgSEQjCXBwUPOc7Y/3OfkoI=";
> +          };
> +        });
> +      }
> +    );
> +  };
> +

Just pushed it, the only way it worked was by using `home-assistant.python`, is this right? It seems odd.
