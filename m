From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stirling-pdf: init module
Date: Fri, 03 May 2024 18:48:53 +0000
Message-ID: <305307.rc1589617941@nixpkgs.nixlore.dev>
In-Reply-To: <305307.rc1572562837@nixpkgs.nixlore.dev>
References: <305307@nixpkgs.nixlore.dev> <305307.rc1572562837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305307#discussion_r1589617941
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
> @@ -0,0 +1,140 @@
> [...]
> +        WorkingDirectory = "/var/lib/stirling-pdf";
> +      };
> +    };
> +
> +    services.stirling-pdf.environment = {
> +      # Default values
> +      SERVER_PORT = builtins.toString cfg.port;
> +      INSTALL_BOOK_AND_ADVANCED_HTML_OPS = "true";

Hmm, not really, it is disabled by default upstream because you need to install calibre I think
