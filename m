From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openfst: 1.8.2 -> 1.8.3
Date: Sun, 14 Jan 2024 15:12:13 +0000
Message-ID: <280667.rc1451750985@nixpkgs.nixlore.dev>
In-Reply-To: <280667.patch.99c921501a06@nixpkgs.nixlore.dev>
References: <280667@nixpkgs.nixlore.dev> <280667.patch.99c921501a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280667#discussion_r1451750985
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openfst/default.nix b/pkgs/development/libraries/openfst/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "openfst";
> -  version = "1.8.2";
> +  version = "1.8.3";
>  
>    src = fetchurl {
>      url = "http://www.openfst.org/twiki/pub/FST/FstDownload/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-3ph782JHIcXVujIa+VdRiY5PS7Qcijbi1k8GJ2Vti0I=";
> +    sha256 = "sha256-B3cUFZ1c8+OKgLbGZW08zCyLi2xQu0G7ZcX+wQeWv1M=";

```suggestion
    hash = "sha256-B3cUFZ1c8+OKgLbGZW08zCyLi2xQu0G7ZcX+wQeWv1M=";
```
