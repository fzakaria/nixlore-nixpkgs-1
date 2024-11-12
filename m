From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fusion: init at 0.8.9
Date: Tue, 12 Nov 2024 21:17:59 +0000
Message-ID: <353616.rc1838784706@nixpkgs.nixlore.dev>
In-Reply-To: <353616.rc1838536580@nixpkgs.nixlore.dev>
References: <353616@nixpkgs.nixlore.dev> <353616.rc1838536580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353616#discussion_r1838784706
X-GitHub-Login: pluiedev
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

We're not using Nginx? I'm just saying that if you are using a reverse proxy, *for example with Nginx*, then you need to leave these unset following upstream instructions
