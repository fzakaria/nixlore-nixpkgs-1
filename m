From: "M0NsTeRRR" <M0NsTeRRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.ms-azuretools.vscode-containers: init at 2.0.3
Date: Sun, 06 Jul 2025 19:50:45 +0000
Message-ID: <422902.c3042418064@nixpkgs.nixlore.dev>
In-Reply-To: <422902@nixpkgs.nixlore.dev>
References: <422902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422902#issuecomment-3042418064
X-GitHub-Login: M0NsTeRRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I did as you said, looks good to me (I hope)
```
❯ nix-shell -E "with import <nixpkgs> {}; callPackage /tmp/nixdev/nixpkgs/pkgs/applications/editors/vscode/extensions/ms-azuretools.vscode-containers/default.nix {}"
fetching path input 'path:/nix/store/0if5dcj3vd4887n2rfj3ja5jx0vfb282-source'
this derivation will be built:
  /nix/store/2ich9krjyyrvjv05pkilqxcmhcngmkys-ms-azuretools-vscode-containers.zip.drv
building '/nix/store/2ich9krjyyrvjv05pkilqxcmhcngmkys-ms-azuretools-vscode-containers.zip.drv'...

trying https://ms-azuretools.gallery.vsassets.io/_apis/public/gallery/publisher/ms-azuretools/extension/vscode-containers/2.0.3/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 1452k  100 1452k    0     0  3998k      0 --:--:-- --:--:-- --:--:-- 4001k
```
