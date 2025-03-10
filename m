From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Mon, 10 Mar 2025 10:21:51 +0000
Message-ID: <375846.rc1987001923@nixpkgs.nixlore.dev>
In-Reply-To: <375846.rc1979816086@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.rc1979816086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r1987001923
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rundeck.nix b/nixos/modules/services/web-apps/rundeck.nix
> @@ -0,0 +1,550 @@
> [...]
> +              "server.ssl.keyStorePassword" = cfg.ssl.keyStorePassword;
> +              "server.ssl.keyPassword" = cfg.ssl.keyPassword;
> +            }
> +          )
> +        )}
> +        EOF
> +
> +        cat > ${cfg.configDir}/framework.properties <<EOF

Same think here because is not only static file.
