From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 5.2.3 -> 5.2.6
Date: Fri, 04 Oct 2024 17:08:29 +0000
Message-ID: <346421.rc1788021942@nixpkgs.nixlore.dev>
In-Reply-To: <346421@nixpkgs.nixlore.dev>
References: <346421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346421#discussion_r1788021942
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/generic.nix b/pkgs/applications/graphics/krita/generic.nix
> @@ -18,7 +18,7 @@ mkDerivation rec {
>  
>    src = fetchurl {
>      url = "mirror://kde/${kde-channel}/krita/${version}/krita-${version}.tar.gz";
> -    inherit hash;
> +    inherit sha256;

```suggestion
    inherit hash;
```
