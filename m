From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: 2025.1.2025022501 -> 2025.2.0
Date: Mon, 10 Mar 2025 06:11:02 +0000
Message-ID: <387455.c2709533690@nixpkgs.nixlore.dev>
In-Reply-To: <387455@nixpkgs.nixlore.dev>
References: <387455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387455#issuecomment-2709533690
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This has the wrong hash, or the file changed upstream.
> 
> ```
> ms-python-python.zip> trying https://ms-python.gallery.vsassets.io/_apis/public/gallery/publisher/ms-python/extension/python/2025.2.0/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
> ms-python-python.zip>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
> ms-python-python.zip>                                  Dload  Upload   Total   Spent    Left  Speed
> ms-python-python.zip> 100 10.3M  100 10.3M    0     0  13.1M      0 --:--:-- --:--:-- --:--:-- 13.1M
> error: hash mismatch in fixed-output derivation '/nix/store/834qx0divx65xs31m5y7hjzjahv1y6g1-ms-python-python.zip.drv':
>          specified: sha256-bq6xcNTzGsnoAcwjn4yyCVN7n4kXOPULHu0V2Vgzu68=
>             got:    sha256-f573A/7s8jVfH1f3ZYZSTftrfBs6iyMWewhorX4Z0Nc=
> error: 1 dependencies of derivation '/nix/store/y55mj6w64szpp56qqbpv8g0n1j6nrdnr-vscode-extension-ms-python-python-2025.2.0.drv' failed to build
> ```
> 
> [The file in question](https://github.com/user-attachments/files/19154114/Microsoft.VisualStudio.Services.VSIXPackage.zip), with hash `sha256-f573A/7s8jVfH1f3ZYZSTftrfBs6iyMWewhorX4Z0Nc=`.
> 
> This also happened with another recently updated VS Code extension: https://github.com/NixOS/nixpkgs/pull/381542#issuecomment-2709219395. So something funny is going on.

See https://github.com/NixOS/nixpkgs/pull/387134#issuecomment-2702053068

At this point I guess it is just upstream who recreated a release.
