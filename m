From: "M0NsTeRRR" <M0NsTeRRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.ms-azuretools.vscode-containers: init at 2.0.3
Date: Sun, 06 Jul 2025 17:29:16 +0000
Message-ID: <422902.c3042273713@nixpkgs.nixlore.dev>
In-Reply-To: <422902@nixpkgs.nixlore.dev>
References: <422902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422902#issuecomment-3042273713
X-GitHub-Login: M0NsTeRRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, thanks for the PR.
> 
> Looks like there's a hash mismatch:
> 
> ```
> building '/nix/store/1fxcid87pqya0wk0bh355y25z8a6clk5-ms-azuretools-vscode-containers.zip.drv'...
> 
> trying https://ms-azuretools.gallery.vsassets.io/_apis/public/gallery/publisher/ms-azuretools/extension/vscode-containers/2.0.3/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
> 100 1452k  100 1452k    0     0  1214k      0  0:00:01  0:00:01 --:--:-- 1214k
> error: hash mismatch in fixed-output derivation '/nix/store/1fxcid87pqya0wk0bh355y25z8a6clk5-ms-azuretools-vscode-containers.zip.drv':
>          specified: sha256-8KnkTptw49xigU+0Zns30YMhIAve70Q6Myx4pFHnOao=
>             got:    sha256-MAeE99XmjIjYbr72UymnkrDKsNRSjNiB1jdffKTosHQ=
> error: 1 dependencies of derivation '/nix/store/c4bfrimgiv3fk98w831ykcjdxkvn3sj3-vscode-extension-ms-azuretools-vscode-containers-2.0.3.drv' failed to build
> ```

Hello,

Thanks I fixed the hash :)

Regards,
