From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerbeetle: 0.14.184 -> 0.15.3
Date: Fri, 22 Mar 2024 04:27:37 +0000
Message-ID: <297607.rc1535037731@nixpkgs.nixlore.dev>
In-Reply-To: <297607.patch.914a4f3fad46@nixpkgs.nixlore.dev>
References: <297607@nixpkgs.nixlore.dev> <297607.patch.914a4f3fad46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297607#discussion_r1535037731
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigerbeetle/package.nix b/pkgs/by-name/ti/tigerbeetle/package.nix
> @@ -14,21 +14,22 @@ let
> [...]
>      owner = "tigerbeetle";
>      repo = "tigerbeetle";
>      rev = "refs/tags/${finalAttrs.version}";
> -    hash = "sha256-7npd5qYrpE1mR/ZiDqH4sxCmjVAvF+R5bnlb3b/8+sk=";
> +    hash = "sha256-3+uCMoOnyvI//ltEaqTIXytUxxgJrfMnFly11WCh66Q=";
>    };
>  
> +  TIGERBEETLE_RELEASE = finalAttrs.version;

```suggestion
  env.TIGERBEETLE_RELEASE = finalAttrs.version;
```
