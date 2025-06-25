From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tpm2 device option
Date: Wed, 25 Jun 2025 09:12:58 +0000
Message-ID: <419703.rc2166228654@nixpkgs.nixlore.dev>
In-Reply-To: <419703.patch.7e99418243c0@nixpkgs.nixlore.dev>
References: <419703@nixpkgs.nixlore.dev> <419703.patch.7e99418243c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419703#discussion_r2166228654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -821,6 +822,16 @@ in
>                    '';
>                  };
>  
> +                tpm2Device = mkOption {
> +                  default = "auto";

Wouldn't we want to default this to null?
