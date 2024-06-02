From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mihomo: add assertion for configFile
Date: Sun, 02 Jun 2024 15:42:52 +0000
Message-ID: <314767.rc1623496029@nixpkgs.nixlore.dev>
In-Reply-To: <314767.rc1620297663@nixpkgs.nixlore.dev>
References: <314767@nixpkgs.nixlore.dev> <314767.rc1620297663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314767#discussion_r1623496029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mihomo.nix b/nixos/modules/services/networking/mihomo.nix
> @@ -54,6 +55,16 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    assertions = [

An assertion prevents you from building the config, so the outcome is the same and it is probably a very strong hint, that you need to set that option
