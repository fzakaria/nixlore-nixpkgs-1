From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hydra-check: 2.0.1 -> 2.0.3
Date: Sat, 01 Feb 2025 20:11:22 +0000
Message-ID: <378570.rc1938337734@nixpkgs.nixlore.dev>
In-Reply-To: <378570.patch.41ada88aeb28@nixpkgs.nixlore.dev>
References: <378570@nixpkgs.nixlore.dev> <378570.patch.41ada88aeb28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378570#discussion_r1938337734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydra-check/package.nix b/pkgs/by-name/hy/hydra-check/package.nix
> @@ -10,16 +10,16 @@
> [...]
>    pname = "hydra-check";
> -  version = "2.0.1";
> +  version = "2.0.2";
>  
>    src = fetchFromGitHub {
>      owner = "nix-community";
>      repo = "hydra-check";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
