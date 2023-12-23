From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kops: 1.28.1 -> 1.28.2
Date: Sat, 23 Dec 2023 07:14:46 +0000
Message-ID: <276138.rc1435511975@nixpkgs.nixlore.dev>
In-Reply-To: <276138.patch.eb986139d62e@nixpkgs.nixlore.dev>
References: <276138@nixpkgs.nixlore.dev> <276138.patch.eb986139d62e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276138#discussion_r1435511975
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
> @@ -61,8 +61,8 @@ rec {
>    };
>  
>    kops_1_28 = mkKops rec {
> -    version = "1.28.1";
> -    sha256 = "sha256-jVaSqBdxg70XODwmFIpufJGXqB4r0UfNc/J+ZnjkhDU=";
> +    version = "1.28.2";
> +    sha256 = "sha256-l8budNU+sXZY/hA6jluM+s5pA43j0stQM5vmkwDPuio=";

```suggestion
    hash = "sha256-l8budNU+sXZY/hA6jluM+s5pA43j0stQM5vmkwDPuio=";
```
