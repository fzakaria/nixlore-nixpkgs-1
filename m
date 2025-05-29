From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epson_201310w: init at 1.0.1
Date: Thu, 29 May 2025 21:59:13 +0000
Message-ID: <411842.rc2114813343@nixpkgs.nixlore.dev>
In-Reply-To: <411842.rc2114660675@nixpkgs.nixlore.dev>
References: <411842@nixpkgs.nixlore.dev> <411842.rc2114660675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411842#discussion_r2114813343
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson_201310w/package.nix b/pkgs/by-name/ep/epson_201310w/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +      Seiko Epson L120 series printers.
> +
> +      To use the driver adjust your configuration.nix file:
> +        services.printing = {
> +          enable = true;
> +          drivers = [ pkgs.epson_201310w ];
> +        };
> +    '';

commited, should i squash it?
