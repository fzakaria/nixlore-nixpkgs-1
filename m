From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 01 Nov 2024 13:13:09 +0000
Message-ID: <332699.rc1825803832@nixpkgs.nixlore.dev>
In-Reply-To: <332699@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1825803832
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/libeufin/common.nix b/nixos/modules/services/libeufin/common.nix
> @@ -58,54 +49,42 @@ libeufinComponent:
> [...]
> -                echo "Bank initialisation complete"
> -              fi
> -            '';
>          };
>  
>          # Database Initialisation
> -        "${serviceName}-dbinit" =
> +        libeufin-dbinit =

Will this now be defined twice, with different contents for both nexus and bank?
