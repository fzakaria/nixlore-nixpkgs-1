From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] desed: 1.2.1 -> 1.2.2
Date: Wed, 16 Oct 2024 19:04:25 +0000
Message-ID: <348746.rc1803653023@nixpkgs.nixlore.dev>
In-Reply-To: <348746@nixpkgs.nixlore.dev>
References: <348746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348746#discussion_r1803653023
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desed/package.nix b/pkgs/by-name/de/desed/package.nix
> @@ -3,22 +3,21 @@
> [...]
> -    rev = "master";
> -    hash = "sha256-iCpEfefXXognk4YI1LLb3mwgaqMw4m3haq/gdS1JbQU=";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-k844tZgZmT1Sx2GNf8nb8HBnMzS59GS+MgU37KoKQaU=";
>    };
>  
> -  cargoHash = "sha256-z2qv394C0GhQC21HuLyvlNjrM65KFEZh1XLj+Y/B9ZM=";
> +  cargoHash = "sha256-g9vc7FBiFRd9tS72YdL6IQ3dTYpyXnaND7MchO/Gfgg=";

```suggestion
  cargoHash = "sha256-3bkNirrvBOqIOhxD5xf3XsdaUMWFVT/lnN3gmZQIB9I=";
```
