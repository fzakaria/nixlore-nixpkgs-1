From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: expose finalPackage
Date: Wed, 05 Feb 2025 21:30:54 +0000
Message-ID: <376818.rc1943687350@nixpkgs.nixlore.dev>
In-Reply-To: <376818.rc1942681790@nixpkgs.nixlore.dev>
References: <376818@nixpkgs.nixlore.dev> <376818.rc1942681790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376818#discussion_r1943687350
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -305,6 +305,14 @@ in {
>        example = "php82";
>      };
>  
> +    packageWithApps = mkOption {
> +      type = types.path;
> +      readOnly = true;
> +      description = ''

hmm I am confused about this request. there is no default defined, so why should i add the `defaultText`?

Maybe you just wanted to add this to the description?
