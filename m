From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stirling-pdf: init module
Date: Sun, 21 Apr 2024 11:43:15 +0000
Message-ID: <305307.rc1573723534@nixpkgs.nixlore.dev>
In-Reply-To: <305307.rc1572561162@nixpkgs.nixlore.dev>
References: <305307@nixpkgs.nixlore.dev> <305307.rc1572561162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305307#discussion_r1573723534
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
> @@ -0,0 +1,140 @@
> [...]
> +      '';
> +      example = literalExpression ''
> +        {
> +          # To enable encryption and let Let's Encrypt take care of certificate
> +          forceSSL = true;
> +          enableACME = true;
> +        }
> +      '';

Well, it cost nothing to have it and doesn't force you to use it (?).
