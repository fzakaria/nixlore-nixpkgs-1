From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entt: 3.12.2 -> 3.13.0
Date: Wed, 17 Jan 2024 06:41:12 +0000
Message-ID: <281436.rc1454723365@nixpkgs.nixlore.dev>
In-Reply-To: <281436.patch.729068650f49@nixpkgs.nixlore.dev>
References: <281436@nixpkgs.nixlore.dev> <281436.patch.729068650f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281436#discussion_r1454723365
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/entt/default.nix b/pkgs/development/libraries/entt/default.nix
> @@ -1,13 +1,13 @@
> [...]
> +  version = "3.13.0";
>  
>    src = fetchFromGitHub {
>      owner = "skypjack";
>      repo = "entt";
>      rev = "v${version}";
> -    sha256 = "sha256-gzoea3IbmpkIZYrfTZA6YgcnDU5EKdXF5Y7Yz2Uaj4A=";
> +    sha256 = "sha256-LiQBKpXSr5+zOgtc+8snGqN/Aq3EHhQjlMBuqDOlSz0=";

```suggestion
    hash = "sha256-LiQBKpXSr5+zOgtc+8snGqN/Aq3EHhQjlMBuqDOlSz0=";
```
