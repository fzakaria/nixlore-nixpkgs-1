From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxidized: switch to tmpfiles
Date: Tue, 29 Apr 2025 12:11:32 +0000
Message-ID: <402646.rc2066188829@nixpkgs.nixlore.dev>
In-Reply-To: <402646.patch.5fffaee9e9f2@nixpkgs.nixlore.dev>
References: <402646@nixpkgs.nixlore.dev> <402646.patch.5fffaee9e9f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402646#discussion_r2066188829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/oxidized.nix b/nixos/modules/services/admin/oxidized.nix
> @@ -80,11 +88,70 @@ in
> [...]
> +              description = "Username for device authentication.";
> +              example = "admin";
> +            };
> +
> +            password = lib.mkOption {
> +              type = lib.types.str;
> +              description = "Password for device authentication.";
> +              example = "password";

Can we easily provide the password in a secure way?
