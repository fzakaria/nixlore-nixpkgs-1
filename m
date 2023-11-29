From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.60.118 -> 1.60.125
Date: Wed, 29 Nov 2023 21:21:46 +0000
Message-ID: <271006.rc1409879378@nixpkgs.nixlore.dev>
In-Reply-To: <271006.patch.0295c486fa85@nixpkgs.nixlore.dev>
References: <271006@nixpkgs.nixlore.dev> <271006.patch.0295c486fa85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271006#discussion_r1409879378
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
> @@ -92,11 +92,11 @@ in
> [...]
>    pname = "brave";
> -  version = "1.60.118";
> +  version = "1.60.125";
>  
>    src = fetchurl {
>      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb";
> -    sha256 = "sha256-Lo9F7z8gJJRId7LBfVTj18C65swDr8C7Mt1gNmXoSoY=";
> +    sha256 = "sha256-ZctJBLEpaOzRK8BppMK7aT0kx00e7zXO+y8U38CCxKo=";

```suggestion
    hash = "sha256-ZctJBLEpaOzRK8BppMK7aT0kx00e7zXO+y8U38CCxKo=";
```
