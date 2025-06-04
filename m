From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ts-warp: 1.5.7 -> 1.5.8
Date: Wed, 04 Jun 2025 19:30:56 +0000
Message-ID: <414015.rc2127295127@nixpkgs.nixlore.dev>
In-Reply-To: <414015.patch.bc9adee2109a@nixpkgs.nixlore.dev>
References: <414015@nixpkgs.nixlore.dev> <414015.patch.bc9adee2109a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414015#discussion_r2127295127
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/ts-warp/package.nix b/pkgs/by-name/ts/ts-warp/package.nix
> @@ -7,13 +7,13 @@
> [...]
>    pname = "ts-warp";
> -  version = "1.5.7";
> +  version = "1.5.8";
>  
>    src = fetchFromGitHub {
>      owner = "mezantrop";
>      repo = "ts-warp";
>      rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
