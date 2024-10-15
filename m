From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] desed: 1.2.1 -> 1.2.2
Date: Tue, 15 Oct 2024 17:35:21 +0000
Message-ID: <348746.rc1801640491@nixpkgs.nixlore.dev>
In-Reply-To: <348746@nixpkgs.nixlore.dev>
References: <348746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348746#discussion_r1801640491
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desed/package.nix b/pkgs/by-name/de/desed/package.nix
> @@ -3,22 +3,21 @@
> [...]
> +  version = "1.2.2";
>  
>    src = fetchFromGitHub {
>      owner = "SoptikHa2";
>      repo = "desed";
> -    rev = "master";
> -    hash = "sha256-iCpEfefXXognk4YI1LLb3mwgaqMw4m3haq/gdS1JbQU=";
> +    rev = "9dc58f95f49be8551001797f8d6065982f977fd7";

```suggestion
    rev = "refs/tags/v${version}";
```
