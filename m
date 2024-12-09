From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fusion: init at 0.8.9
Date: Mon, 09 Dec 2024 07:46:29 +0000
Message-ID: <353616.rc1875513576@nixpkgs.nixlore.dev>
In-Reply-To: <353616.rc1838536580@nixpkgs.nixlore.dev>
References: <353616@nixpkgs.nixlore.dev> <353616.rc1838536580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353616#discussion_r1875513576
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

I'm not exactly familiar with Nginx 🤦🏼‍♀️ Is there an example I can look at?
