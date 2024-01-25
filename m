From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miller: 6.10.0 -> 6.11.0
Date: Thu, 25 Jan 2024 09:26:29 +0000
Message-ID: <283434.rc1466078497@nixpkgs.nixlore.dev>
In-Reply-To: <283434.patch.2f99ad0e78b9@nixpkgs.nixlore.dev>
References: <283434@nixpkgs.nixlore.dev> <283434.patch.2f99ad0e78b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283434#discussion_r1466078497
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/miller/default.nix b/pkgs/tools/text/miller/default.nix
> @@ -2,18 +2,18 @@
> [...]
> +  version = "6.11.0";
>  
>    src = fetchFromGitHub {
>      owner = "johnkerl";
>      repo = "miller";
>      rev = "v${version}";
> -    sha256 = "sha256-q807J1VWzfdxz4/KAGGCDQ8Bb4T8wwRRiiIEl6M37Co=";
> +    sha256 = "sha256-MmQBj3ANiObyTsAW55Bh9p94Pu+ynySaxHjHjpBacno=";

```suggestion
    hash = "sha256-MmQBj3ANiObyTsAW55Bh9p94Pu+ynySaxHjHjpBacno=";
```
