From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Sat, 28 Sep 2024 22:02:33 +0000
Message-ID: <318727.rc1779806862@nixpkgs.nixlore.dev>
In-Reply-To: <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1779806862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -1,36 +1,64 @@
> [...]
> +        CONNECTION_CHARSET = "utf8";
> +      };
> +    }
> +  );
>  
> -  seafileConf = settingsFormat.generate "seafile.conf" cfg.seafileSettings;
> +  seafileConf = settingsFormat.generate "seafile.conf" (
> +    cfg.seafileSettings

same here
