From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Mon, 02 Jun 2025 16:09:39 +0000
Message-ID: <347353.rc2121604880@nixpkgs.nixlore.dev>
In-Reply-To: <347353.rc2119614544@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.rc2119614544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r2121604880
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
> @@ -0,0 +1,224 @@
> [...]
> +      name = mkOption {
> +        type = types.str;
> +        default = "linkwarden";
> +        description = "The name of the Linkwarden database.";
> +      };
> +      host = mkOption {
> +        type = types.str;
> +        default = "/run/postgresql";

Ok, feel free to disgregard.
