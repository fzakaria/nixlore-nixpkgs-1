From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabinpkg: 0.10.1 -> 0.11.0, renamed from poac
Date: Mon, 06 Jan 2025 01:44:24 +0000
Message-ID: <371042.rc1903403181@nixpkgs.nixlore.dev>
In-Reply-To: <371042@nixpkgs.nixlore.dev>
References: <371042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371042#discussion_r1903403181
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cabin/package.nix b/pkgs/by-name/ca/cabin/package.nix
> @@ -1,46 +1,73 @@
> [...]
>  
>    src = fetchFromGitHub {
> -    owner = "impallari";
> -    repo = "Cabin";
> -    rev = "982839c790e9dc57c343972aa34c51ed3b3677fd";
> -    hash = "sha256-9l4QcwCot340Bq41ER68HSZGQ9h0opyzgG3DG/fVZ5s=";
> +    owner = "cabinpkg";
> +    repo = pname;

```suggestion
    repo = "cabin";
```

`repo = pname;` is to be avoided.
