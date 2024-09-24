From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] amberol: 0.10.3 -> 2024.1
Date: Tue, 24 Sep 2024 11:35:32 +0000
Message-ID: <344195.rc1773168721@nixpkgs.nixlore.dev>
In-Reply-To: <344195.patch.035b0edd66ae@nixpkgs.nixlore.dev>
References: <344195@nixpkgs.nixlore.dev> <344195.patch.035b0edd66ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344195#discussion_r1773168721
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amberol/package.nix b/pkgs/by-name/am/amberol/package.nix
> @@ -1,40 +1,41 @@
> [...]
>      rev = version;
> -    hash = "sha256-nAoUO0bGToNGD2W8qJmTegrETOJDdM04hI1jjiYkZXI=";
> +    hash = "sha256-WuyvTgh9Qc5WcgEssxkytwQpSACd82l5WKeMD0NFOp8=";
>    };
>  
>    cargoDeps = rustPlatform.fetchCargoTarball {
>      inherit src;
>      name = "${pname}-${version}";

```suggestion
    name = "amberol-${version}";
```
