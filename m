From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lens: 2024.11.261604 -> 2025.5.81206
Date: Sun, 25 May 2025 10:18:50 +0000
Message-ID: <408617.rc2106154336@nixpkgs.nixlore.dev>
In-Reply-To: <408617.patch.1b7ba408da48@nixpkgs.nixlore.dev>
References: <408617@nixpkgs.nixlore.dev> <408617.patch.1b7ba408da48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408617#discussion_r2106154336
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lens/package.nix b/pkgs/by-name/le/lens/package.nix
> @@ -8,20 +8,20 @@
> [...]
> -  version = "2024.11.261604";
> +  version = "2025.5.81206";
>  
>    sources = {
>      x86_64-linux = {
>        url = "https://api.k8slens.dev/binaries/Lens-${version}-latest.x86_64.AppImage";
> -      hash = "sha256-AbuEU5gOckVU+eDIFnomc7ryLq68ihuk3c0XosoJp74=";
> +      hash = "sha256-JZtG3UWG2kZ8CDArElZE+dhVNBlW1WBSamwSjVpu9rw=";

```suggestion
      hash = "sha256-AykWbo8uZ/yBmsgX7e/Jn6iUo/Vser5r4kznoNA148s=";
```
How did you generate these hashes? This one didn't work for me
