From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] composefs: 1.0.7 -> 1.0.8
Date: Fri, 07 Feb 2025 17:02:42 +0000
Message-ID: <370671.rc1946869508@nixpkgs.nixlore.dev>
In-Reply-To: <370671.patch.2d9b8fe5d3a0@nixpkgs.nixlore.dev>
References: <370671@nixpkgs.nixlore.dev> <370671.patch.2d9b8fe5d3a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370671#discussion_r1946869508
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/composefs/package.nix b/pkgs/by-name/co/composefs/package.nix
> @@ -24,13 +24,13 @@
> [...]
>    pname = "composefs";
> -  version = "1.0.7";
> +  version = "1.0.8";
>  
>    src = fetchFromGitHub {
>      owner = "containers";
>      repo = "composefs";
>      rev = "v${finalAttrs.version}";

Nitpick: 

```suggestion
    tag = "v${finalAttrs.version}";
```
