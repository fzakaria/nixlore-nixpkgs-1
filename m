From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: expose finalPackage
Date: Wed, 05 Feb 2025 11:14:08 +0000
Message-ID: <376818.rc1942682296@nixpkgs.nixlore.dev>
In-Reply-To: <376818.patch.8688bb5ab042@nixpkgs.nixlore.dev>
References: <376818@nixpkgs.nixlore.dev> <376818.patch.8688bb5ab042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376818#discussion_r1942682296
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -305,6 +305,14 @@ in {
>        example = "php82";
>      };
>  
> +    packageWithApps = mkOption {

What about `finalPackage`? I think that clearly communicates the intent, that this is the package with all modifications, that gets used in the end.
