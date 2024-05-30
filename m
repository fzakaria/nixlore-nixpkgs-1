From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mihomo: add assertion for configFile
Date: Thu, 30 May 2024 09:24:08 +0000
Message-ID: <314767.rc1620331919@nixpkgs.nixlore.dev>
In-Reply-To: <314767.rc1620297663@nixpkgs.nixlore.dev>
References: <314767@nixpkgs.nixlore.dev> <314767.rc1620297663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314767#discussion_r1620331919
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mihomo.nix b/nixos/modules/services/networking/mihomo.nix
> @@ -54,6 +55,16 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    assertions = [

Wouldn't that show message like "config.xxx is used but not defined"? An assertion would probably give better warning message.
