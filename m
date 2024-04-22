From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce types.hexStr
Date: Mon, 22 Apr 2024 20:49:52 +0000
Message-ID: <301039.rc1575343832@nixpkgs.nixlore.dev>
In-Reply-To: <301039.rc1564613505@nixpkgs.nixlore.dev>
References: <301039@nixpkgs.nixlore.dev> <301039.rc1564613505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301039#discussion_r1575343832
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -373,6 +373,14 @@ rec {
>        merge = mergeEqualOption;
>      };
>  
> +    hexStr = mkOptionType {
> +      name = "hexStr";
> +      description = "hexadecimal value represented as string";

In line with https://github.com/NixOS/nixpkgs/pull/301039#discussion_r1575343406:

```suggestion
      description = "string of hexadecimal digits";
```
