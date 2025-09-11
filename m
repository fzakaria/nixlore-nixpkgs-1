From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloudflare-ddns: init at 1.15.1
Date: Thu, 11 Sep 2025 23:21:23 +0000
Message-ID: <394668.rc2342563895@nixpkgs.nixlore.dev>
In-Reply-To: <394668.patch.9007662fd02c@nixpkgs.nixlore.dev>
References: <394668@nixpkgs.nixlore.dev> <394668.patch.9007662fd02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394668#discussion_r2342563895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflare-ddns.nix b/nixos/modules/services/networking/cloudflare-ddns.nix
> @@ -0,0 +1,327 @@
> [...]
> +    uptimeKuma = lib.mkOption {
> +      type = lib.types.nullOr lib.types.str;
> +      default = null;
> +      description = "URL for Uptime Kuma push monitor endpoint (optional).";
> +      example = "https://status.example.com/api/push/tag?status=up&msg=OK&ping=";
> +    };
> +
> +    shoutrrr = lib.mkOption {

Is there a way to supply secrets here securely?
