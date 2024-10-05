From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mongodb: mongodb-5_0 -> mongodb-7_0; mongodb-5_0: drop; unifi: unifi7 -> unifi8; unifi{7,-video}: drop
Date: Sat, 05 Oct 2024 19:50:14 +0000
Message-ID: <345625.rc1788683858@nixpkgs.nixlore.dev>
In-Reply-To: <345625.rc1788675138@nixpkgs.nixlore.dev>
References: <345625@nixpkgs.nixlore.dev> <345625.rc1788675138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345625#discussion_r1788683858
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -27,24 +27,19 @@ in
> [...]
>      services.unifi.mongodbPackage = lib.mkPackageOption pkgs "mongodb" {
> -      default = "mongodb-5_0";
> -      extraDescription = ''
> -        ::: {.note}
> -        unifi7 officially only supports mongodb up until 4.4 but works with 5.0.
> -        :::
> -      '';
> +      default = "mongodb-7_0";

I had a go at expanding the message; let me know what you think.
