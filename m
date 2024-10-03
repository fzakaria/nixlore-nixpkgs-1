From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/authentik: init module, authentik: 2024.6.4 -> 2024.8.3
Date: Thu, 03 Oct 2024 16:03:17 +0000
Message-ID: <345940.rc1786485995@nixpkgs.nixlore.dev>
In-Reply-To: <345940.patch.98cb289a8361@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev> <345940.patch.98cb289a8361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940#discussion_r1786485995
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authentik.nix b/nixos/modules/services/security/authentik.nix
> @@ -0,0 +1,233 @@
> [...]
> +      type = types.str;
> +      default = "authentik";
> +      description = "The user immich should run as.";
> +    };
> +    group = mkOption {
> +      type = types.str;
> +      default = "authentik";
> +      description = "The group immich should run as.";

You probably forgot to replace immich with authentik
