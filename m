From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lk-jwt-service: 0-unstable-2024-04-27 -> 0.1.1
Date: Tue, 28 Jan 2025 18:51:18 +0000
Message-ID: <377535.rc1932697382@nixpkgs.nixlore.dev>
In-Reply-To: <377535.patch.3fd5d94c538c@nixpkgs.nixlore.dev>
References: <377535@nixpkgs.nixlore.dev> <377535.patch.3fd5d94c538c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377535#discussion_r1932697382
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lk/lk-jwt-service/package.nix b/pkgs/by-name/lk/lk-jwt-service/package.nix
> @@ -6,23 +6,19 @@
> [...]
> +  version = "0.1.1";
>  
>    src = fetchFromGitHub {
>      owner = "element-hq";
>      repo = "lk-jwt-service";
> -    rev = "4a295044a4d0bd2af4474bf6a8a14fd0596ecf9e";
> -    hash = "sha256-dN4iJ8P0u5dbZ93mp/FumcvByP7EpQhOvR+Oe4COWXQ=";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
