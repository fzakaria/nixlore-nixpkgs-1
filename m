From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vscode-extensions: update 6 extensions
Date: Mon, 10 Mar 2025 01:30:41 +0000
Message-ID: <381542.c2709219395@nixpkgs.nixlore.dev>
In-Reply-To: <381542@nixpkgs.nixlore.dev>
References: <381542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381542#issuecomment-2709219395
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m seeing the reverse of that hash mismatch.

```
astro-build-astro-vscode.zip> trying https://astro-build.gallery.vsassets.io/_apis/public/gallery/publisher/astro-build/extension/astro-vscode/2.15.4/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
astro-build-astro-vscode.zip>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
astro-build-astro-vscode.zip>                                  Dload  Upload   Total   Spent    Left  Speed
astro-build-astro-vscode.zip> 100 4344k  100 4344k    0     0   135k      0  0:00:32  0:00:32 --:--:--  207k
error: hash mismatch in fixed-output derivation '/nix/store/lqipp79li85v9jy2iigqygp249pchbpm-astro-build-astro-vscode.zip.drv':
         specified: sha256-gpDbEasdrpY9Djd6g9lUYXcMFZRBMn7P4wW0/iU+qz8=
            got:    sha256-dyv7GTscj57Uc+HgImXETKW8olGcWpL+FyAHoS36rmk=
error: 1 dependencies of derivation '/nix/store/gzn7rnw5vbm40lyf6ghkrwp2a6v1if11-vscode-extension-astro-build-astro-vscode-2.15.4.drv' failed to build
```

[The file in question](https://github.com/user-attachments/files/19153993/Microsoft.VisualStudio.Services.VSIXPackage.zip), with hash `sha256-dyv7GTscj57Uc+HgImXETKW8olGcWpL+FyAHoS36rmk=`.
