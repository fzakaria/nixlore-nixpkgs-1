From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.paperless: add extra files OCR
Date: Wed, 09 Apr 2025 20:03:18 +0000
Message-ID: <396946.rc2036064581@nixpkgs.nixlore.dev>
In-Reply-To: <396946.patch.88e40e42ef19@nixpkgs.nixlore.dev>
References: <396946@nixpkgs.nixlore.dev> <396946.patch.88e40e42ef19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396946#discussion_r2036064581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -357,6 +357,14 @@ in
>          description = "Settings to pass to the document exporter as CLI arguments.";
>        };
>      };
> +
> +    enableExtraFilesOCR = lib.mkOption {

```suggestion
    configureTika = lib.mkOption {
```
I would name it like this because the docs mention tika first and only gotenberge as a side service. https://docs.paperless-ngx.com/configuration/#tika
