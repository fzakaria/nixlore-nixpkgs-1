From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] baikal: init at 0.10.1
Date: Mon, 07 Apr 2025 11:48:09 +0000
Message-ID: <370473.rc2031069707@nixpkgs.nixlore.dev>
In-Reply-To: <370473.rc2030913491@nixpkgs.nixlore.dev>
References: <370473@nixpkgs.nixlore.dev> <370473.rc2030913491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370473#discussion_r2031069707
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/baikal.nix b/nixos/modules/services/web-apps/baikal.nix
> @@ -0,0 +1,134 @@
> [...]
> +            fastcgi_param  SCRIPT_FILENAME  $document_root$fastcgi_script_name;
> +            fastcgi_param  PATH_INFO        $fastcgi_path_info;
> +          }
> +        '';
> +      };
> +    };
> +
> +    users.users.${cfg.user} = lib.optionalAttrs (cfg.user == common-name) {

Done.
