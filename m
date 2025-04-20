From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qmmp: 2.1.8 -> 2.2.5, move to by-name
Date: Sun, 20 Apr 2025 17:14:50 +0000
Message-ID: <397854.rc2051770744@nixpkgs.nixlore.dev>
In-Reply-To: <397854.patch.29cbd49b11bb@nixpkgs.nixlore.dev>
References: <397854@nixpkgs.nixlore.dev> <397854.patch.29cbd49b11bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397854#discussion_r2051770744
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qm/qmmp/package.nix b/pkgs/by-name/qm/qmmp/package.nix
> @@ -57,24 +55,24 @@
> [...]
>    pname = "qmmp";
> -  version = "2.1.8";
> +  version = "2.2.4";
>  
>    src = fetchurl {
> -    url = "https://qmmp.ylsoftware.com/files/qmmp/2.1/${pname}-${version}.tar.bz2";
> -    hash = "sha256-hGphQ8epqym47C9doiSOQd3yc28XwV2UsNc7ivhaae4=";
> +    url = "https://qmmp.ylsoftware.com/files/qmmp/2.2/${pname}-${version}.tar.bz2";

```suggestion
    url = "https://qmmp.ylsoftware.com/files/qmmp/2.2/qmmp-${finalAttrs.version}.tar.bz2";
```
