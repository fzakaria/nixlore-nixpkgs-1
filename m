From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcodeIntel: 20240531 -> 20240813
Date: Thu, 15 Aug 2024 11:30:58 +0000
Message-ID: <334505.rc1718286473@nixpkgs.nixlore.dev>
In-Reply-To: <334505.patch.598f10afeb70@nixpkgs.nixlore.dev>
References: <334505@nixpkgs.nixlore.dev> <334505.patch.598f10afeb70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334505#discussion_r1718286473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/microcode/intel.nix b/pkgs/os-specific/linux/microcode/intel.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "20240813";
>  
>    src = fetchFromGitHub {
>      owner = "intel";
>      repo = "Intel-Linux-Processor-Microcode-Data-Files";
>      rev = "microcode-${version}";
> -    hash = "sha256-64vcEc3UiiV5Rg4Eh3Wsi/WSCj5DbjvZBzKLr7EgNOU=";
> +    hash = "sha256-mn08MCa25yDUjdgl9ck6ucc/EGUjoMehjzZcaHvbW6A=";

```suggestion
    hash = "sha256-O2UWa04MnU9ndzvWy8fruOTm85PexEd+i1McQNz6uFE=";
```
