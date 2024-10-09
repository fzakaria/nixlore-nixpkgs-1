From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire: 6.9.8 -> 6.13.3
Date: Wed, 09 Oct 2024 19:06:17 +0000
Message-ID: <347273.rc1794073836@nixpkgs.nixlore.dev>
In-Reply-To: <347273.patch.1f8d608c06b2@nixpkgs.nixlore.dev>
References: <347273@nixpkgs.nixlore.dev> <347273.patch.1f8d608c06b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347273#discussion_r1794073836
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/frostwire/frostwire-bin.nix b/pkgs/applications/networking/p2p/frostwire/frostwire-bin.nix
> @@ -1,12 +1,12 @@
> [...]
> +  version = "6.13.3";
>    pname = "frostwire";
>  
>    src = fetchurl {
> -    url = "https://dl.frostwire.com/frostwire/${version}/frostwire-${version}.amd64.tar.gz";
> -    sha256 = "sha256-gslNdvxA4rGKg0bjf2KWw7w9NMp3zqrii144AfKsV4s=";
> +    url = "https://github.com/frostwire/frostwire/releases/download/frostwire-desktop-${version}-build-322/frostwire-${version}.amd64.tar.gz";
> +    sha256 = "sha256-wRT8Oo+niOFBpEnq3pgjO9jpagZMgSE44V9RBYnGwig=";

```suggestion
    hash = "sha256-wRT8Oo+niOFBpEnq3pgjO9jpagZMgSE44V9RBYnGwig=";
```
