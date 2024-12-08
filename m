From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fusion: init at 0.8.9
Date: Sun, 08 Dec 2024 02:29:28 +0000
Message-ID: <353616.rc1874599184@nixpkgs.nixlore.dev>
In-Reply-To: <353616.rc1838536580@nixpkgs.nixlore.dev>
References: <353616@nixpkgs.nixlore.dev> <353616.rc1838536580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353616#discussion_r1874599184
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/fusion.nix b/nixos/modules/services/web-apps/fusion.nix
> @@ -0,0 +1,144 @@
> [...]
> +      description = ''
> +        The paths to the TLS certificate and key files for Fusion.
> +
> +        If these options are set, then Fusion can only be accessed through a secure
> +        TLS connection. If you are using a reverse proxy like Nginx to handle HTTPS,
> +        please leave these unset.
> +      '';
> +    };

I believe this may have more been of a recommendation *to* use Nginx over this, as most modules will do that over exposing TLS cert options like this and accessing services directly

I think it could be a good addition here as well, but not a blocker by any means
