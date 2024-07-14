From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archipelago: init at 0.5.0
Date: Sun, 14 Jul 2024 20:08:08 +0000
Message-ID: <326692.rc1677197448@nixpkgs.nixlore.dev>
In-Reply-To: <326692.patch.d41bae0f1479@nixpkgs.nixlore.dev>
References: <326692@nixpkgs.nixlore.dev> <326692.patch.d41bae0f1479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326692#discussion_r1677197448
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archipelago/package.nix b/pkgs/by-name/ar/archipelago/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  version = "0.5.0";
> +  src = fetchurl {
> +    url = "https://github.com/ArchipelagoMW/Archipelago/releases/download/${version}/Archipelago_${version}_linux-x86_64.AppImage";
> +    hash = "sha256-Dw5BBfCthB9xUJXYmnmIwmqlT/L24QZnKyELLjPGNRA=";
> +  };
> +
> +  appimageContents = appimageTools.extractType2 { inherit pname version src; };
> +

```suggestion
```
Nitpick, unnecessary empty line.
