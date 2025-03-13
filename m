From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.oops418.nix-env-picker: init at 0.0.4
Date: Thu, 13 Mar 2025 18:57:38 +0000
Message-ID: <389548.r2683086860@nixpkgs.nixlore.dev>
In-Reply-To: <389548@nixpkgs.nixlore.dev>
References: <389548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389548#pullrequestreview-2683086860
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Oops ! I wrote my initial message too quickly.

There's a build failure, a hash mismatch:

```
trying https://io-github-oops418.gallery.vsassets.io/_apis/public/gallery/publisher/io-github-oops418/extension/nix-env-picker/0.0.4/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  307k  100  307k    0     0   517k      0 --:--:-- --:--:-- --:--:--  518k
error: hash mismatch in fixed-output derivation '/nix/store/l28959196l2cg4xc69w2fbgi9v0439b5-io-github-oops418-nix-env-picker.zip.drv':
         specified: sha256-WoeWCLKvwjodOsohic65kAA4Pbl4TBpnnctvLY5Xtgw=
            got:    sha256-LGw7Pd72oVgMqhKPX1dV2EgluX0/4rvKVb7Fx2H6hOI=
```
