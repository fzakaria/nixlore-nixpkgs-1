From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invoiceplane: fix source hash
Date: Fri, 09 Feb 2024 22:43:43 +0000
Message-ID: <287572.rc1484869111@nixpkgs.nixlore.dev>
In-Reply-To: <287572.patch.9f89f93f5287@nixpkgs.nixlore.dev>
References: <287572@nixpkgs.nixlore.dev> <287572.patch.9f89f93f5287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287572#discussion_r1484869111
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/invoiceplane/default.nix b/pkgs/servers/web-apps/invoiceplane/default.nix
> @@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "https://github.com/InvoicePlane/InvoicePlane/releases/download/v${version}/v${version}.zip";
> -    sha256 = "sha256-QSl/9hnAd9QxQm0xyZJ4ElIQDSOVStSzWa+fq3AJHjw=";
> +    sha256 = "sha256-66vXxE4pTUMkmPalLgJrCt2pl2BSWOJ3tiJ5K5wspYY=";

```suggestion
    hash = "sha256-66vXxE4pTUMkmPalLgJrCt2pl2BSWOJ3tiJ5K5wspYY=";
```
