From: "sdellysse" <sdellysse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Filebrowser service
Date: Fri, 10 May 2024 20:58:13 +0000
Message-ID: <306615.rc1597225232@nixpkgs.nixlore.dev>
In-Reply-To: <306615.rc1597221005@nixpkgs.nixlore.dev>
References: <306615@nixpkgs.nixlore.dev> <306615.rc1597221005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306615#discussion_r1597225232
X-GitHub-Login: sdellysse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/filebrowser.nix b/nixos/modules/services/misc/filebrowser.nix
> @@ -0,0 +1,89 @@
> [...]
> +        description = "Open ports in firewall for Filebrowser web interface";
> +      };
> +      package = lib.mkPackageOption pkgs "filebrowser" { };
> +      user = lib.mkOption {
> +        type = lib.types.str;
> +        default = "filebrowser";
> +        description = "User under which Filebrowser runs";
> +      };

sounds good. I usually default to trying to put stuff in lexical order when possible but I'll take the advice :+1:
