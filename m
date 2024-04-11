From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-4_4: drop
Date: Thu, 11 Apr 2024 22:32:21 +0000
Message-ID: <303318.rc1561821397@nixpkgs.nixlore.dev>
In-Reply-To: <303318.patch.11f3e0c15d7e@nixpkgs.nixlore.dev>
References: <303318@nixpkgs.nixlore.dev> <303318.patch.11f3e0c15d7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303318#discussion_r1561821397
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -39,10 +39,10 @@ in
> [...]
>  
>      services.unifi.mongodbPackage = lib.mkPackageOption pkgs "mongodb" {
> -      default = "mongodb-4_4";
> +      default = "mongodb-5_0";
>        extraDescription = ''
>          ::: {.note}
> -        unifi7 officially only supports mongodb up until 3.6 but works with 4.4.
> +        unifi7 officially only supports mongodb up until 3.6 but works with 5.0.

```suggestion
        unifi7 officially only supports mongodb up until 4.4 but works with 5.0.
```

See [7.5.187 release](https://community.ui.com/releases/UniFi-Network-Application-7-5-187/408b64c5-a485-4a37-843c-31e87140be64)
