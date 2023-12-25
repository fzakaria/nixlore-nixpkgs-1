From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pgadmin: add passwordLength setting and check
Date: Mon, 25 Dec 2023 21:50:38 +0000
Message-ID: <270876.rc1436157322@nixpkgs.nixlore.dev>
In-Reply-To: <270876.patch.bc21d288f4f0@nixpkgs.nixlore.dev>
References: <270876@nixpkgs.nixlore.dev> <270876.patch.bc21d288f4f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270876#discussion_r1436157322
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/pgadmin.nix b/nixos/modules/services/admin/pgadmin.nix
> @@ -43,12 +43,19 @@ in
> [...]
> +        Initial password file for the pgAdmin account. Minimum length by default is 6.
> +        Please see services.pgadmin.passwordLength.
>          NOTE: Should be string not a store path, to prevent the password from being world readable
>        '';
>        type = types.path;
>      };
>  
> +    passwordLength = mkOption {

Shouldn't this be minimumPasswordLength?
