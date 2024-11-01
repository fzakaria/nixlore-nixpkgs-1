From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/openvpn: configs supports customArguments
Date: Fri, 01 Nov 2024 10:48:20 +0000
Message-ID: <329265.rc1825691861@nixpkgs.nixlore.dev>
In-Reply-To: <329265.patch.e81d72526814@nixpkgs.nixlore.dev>
References: <329265@nixpkgs.nixlore.dev> <329265.patch.e81d72526814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329265#discussion_r1825691861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
> @@ -149,6 +149,13 @@ in
>              '';
>            };
>  
> +          additionalArgs = mkOption {
> +            default = "";
> +            example = "--pkcs11-id '$PKCS11ID'";
> +            type = types.str;

This should be a list type
