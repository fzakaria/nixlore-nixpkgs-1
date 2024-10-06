From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mongodb: mongodb-5_0 -> mongodb-7_0; mongodb-5_0: drop; unifi: unifi7 -> unifi8; unifi{7,-video}: drop
Date: Sun, 06 Oct 2024 19:27:38 +0000
Message-ID: <345625.rc1789218741@nixpkgs.nixlore.dev>
In-Reply-To: <345625.patch.b0395df085e4@nixpkgs.nixlore.dev>
References: <345625@nixpkgs.nixlore.dev> <345625.patch.b0395df085e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345625#discussion_r1789218741
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -92,6 +87,29 @@ in
> [...]
> +        );
> +        message = ''
> +          Support for UniFi < 8 has been dropped; please explicitly set
> +          `services.unifi.unifiPackage` and `services.unifi.mongoDbPackage`.
> +
> +          Note that the previous default MongoDB version was 5.0 and MongoDB
> +          only supports migrating one major version at a time; therefore, you
> +          may wish to set `services.unifi.mongoDbPackage = pkgs.mongodb-6_0;`

```suggestion
          may wish to set `services.unifi.mongodbPackage = pkgs.mongodb-6_0;`
```
