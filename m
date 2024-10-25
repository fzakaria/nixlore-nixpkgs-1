From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutagen: 0.17.1 -> 0.17.6
Date: Fri, 25 Oct 2024 13:16:28 +0000
Message-ID: <349290.rc1816667539@nixpkgs.nixlore.dev>
In-Reply-To: <349290.patch.cf76bfffda84@nixpkgs.nixlore.dev>
References: <349290@nixpkgs.nixlore.dev> <349290.patch.cf76bfffda84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349290#discussion_r1816667539
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mutagen/default.nix b/pkgs/tools/misc/mutagen/default.nix
> @@ -21,7 +21,7 @@ buildGoModule rec {
>      postFetch = ''
>        rm $out/mutagen # Keep only mutagen-agents.tar.gz.
>      '';
> -    hash = "sha256-RFB1/gzLjs9w8mebEd4M9Ldv3BrLIj2RsN/QAIJi45E=";
> +    hash = "sha256-0Oh5k2tKhQzlL8E6vWEMDyZ1JGw329K5E7Y8kam2Sec=";

```suggestion
    hash = "sha256-EGMBsv6WjmWj/tOhtOORd6eqHmdfJb5pxPrb3zr/ynI=";
```
