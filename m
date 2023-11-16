From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zim: 0.75.1 -> 0.75.2
Date: Thu, 16 Nov 2023 15:26:19 +0000
Message-ID: <267719.rc1395903956@nixpkgs.nixlore.dev>
In-Reply-To: <267719.patch.ff7d0f511869@nixpkgs.nixlore.dev>
References: <267719@nixpkgs.nixlore.dev> <267719.patch.ff7d0f511869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267719#discussion_r1395903956
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/zim/default.nix b/pkgs/applications/office/zim/default.nix
> @@ -7,11 +7,11 @@
> [...]
>    pname = "zim";
> -  version = "0.75.1";
> +  version = "0.75.2";
>  
>    src = fetchurl {
>      url = "https://zim-wiki.org/downloads/zim-${version}.tar.gz";
> -    sha256 = "sha256-iOF11/fhQYlvnpWJidJS1yJVavF7xLxvBl59VCh9A4U=";
> +    sha256 = "sha256-QIkNsFsWeNHEcXhGHHZyJDMMW2lNvdwMJLGxeCZaLdI=";

```suggestion
    hash = "sha256-QIkNsFsWeNHEcXhGHHZyJDMMW2lNvdwMJLGxeCZaLdI=";
```
