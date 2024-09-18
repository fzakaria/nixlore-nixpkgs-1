From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] messer-slim: 4.2.2 -> 4.3
Date: Wed, 18 Sep 2024 03:40:59 +0000
Message-ID: <342699.rc1764348831@nixpkgs.nixlore.dev>
In-Reply-To: <342699.patch.d5a127120531@nixpkgs.nixlore.dev>
References: <342699@nixpkgs.nixlore.dev> <342699.patch.d5a127120531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342699#discussion_r1764348831
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/messer-slim/default.nix b/pkgs/applications/science/biology/messer-slim/default.nix
> @@ -1,14 +1,14 @@
> [...]
>    pname = "messer-slim";
>  
>    src = fetchFromGitHub {
>      owner = "MesserLab";
>      repo = "SLiM";
>      rev = "v${version}";
> -    sha256 = "sha256-TlB7Hj4pVN4p4VanACWjQBeTxP9/DvRvdCdgelrXx60=";
> +    sha256 = "sha256-Hgh1ianEdITRUIDKLiLW32kQlPlXKIfN4PSv3cOXTGI=";

```suggestion
    hash = "sha256-Hgh1ianEdITRUIDKLiLW32kQlPlXKIfN4PSv3cOXTGI=";
```
