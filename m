From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: remove recommendedZstdSettings, add experimental option
Date: Thu, 13 Feb 2025 14:45:56 +0000
Message-ID: <381678.rc1954636792@nixpkgs.nixlore.dev>
In-Reply-To: <381678.patch.db75f901032d@nixpkgs.nixlore.dev>
References: <381678@nixpkgs.nixlore.dev> <381678.patch.db75f901032d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381678#discussion_r1954636792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -527,11 +527,11 @@ in
> [...]
>  
> -      recommendedZstdSettings = mkOption {
> +      experimentalZstdSettings = mkOption {
>          default = false;
>          type = types.bool;
>          description = ''
> -          Enable recommended zstd settings.
> +          Enable buggy zstd module with recommended settings.

```suggestion
          Enable alpha quality zstd module with recommended settings.
```
