From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantum-driver: 1.1.84 -> 1.1.106
Date: Sat, 10 Feb 2024 09:35:24 +0000
Message-ID: <287705.rc1485032947@nixpkgs.nixlore.dev>
In-Reply-To: <287705.patch.7fc7fafa4fe5@nixpkgs.nixlore.dev>
References: <287705@nixpkgs.nixlore.dev> <287705.patch.7fc7fafa4fe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287705#discussion_r1485032947
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/pantum-driver/default.nix b/pkgs/misc/drivers/pantum-driver/default.nix
> @@ -18,11 +18,11 @@ let
> [...]
> -  version = "1.1.84";
> +  version = "1.1.106";
>  
>    src = fetchzip {
> -    url = "https://drivers.pantum.com/Pantum_Ubuntu_Driver_V${version}_1.zip";
> -    sha256 = "sha256-UJzYBsGj/TMhQoMourx7UPGBpN0MPi4pEN8m1sXLw/g=";
> +    url = "https://drivers.pantum.com/userfiles/files/download/drive/Pantum%20Ubuntu%20Driver%20V1_1_106.zip";
> +    sha256 = "sha256-FzR/wC73dJ4+rqFT+JvTduxzcozJIAs6jADNbmJby+M=";

```suggestion
    hash = "sha256-FzR/wC73dJ4+rqFT+JvTduxzcozJIAs6jADNbmJby+M=";
```
