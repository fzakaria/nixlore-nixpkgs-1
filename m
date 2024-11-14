From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conduktor-ctl: init at 0.4.0
Date: Thu, 14 Nov 2024 16:35:50 +0000
Message-ID: <355458.rc1842555126@nixpkgs.nixlore.dev>
In-Reply-To: <355458.patch.b5e8ee3b3abf@nixpkgs.nixlore.dev>
References: <355458@nixpkgs.nixlore.dev> <355458.patch.b5e8ee3b3abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355458#discussion_r1842555126
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conduktor-ctl/package.nix b/pkgs/by-name/co/conduktor-ctl/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = {
> +    description = "Conduktor CLI to perform operations directly from your command line or a CI/CD pipeline";
> +    homepage = "https://github.com/conduktor/ctl";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ marnas ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;
> +  };

Missing mainProgram
