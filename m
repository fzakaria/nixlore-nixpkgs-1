From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hash mismatch for github.copilot-chat vscode extension
Date: Wed, 13 Mar 2024 16:14:55 +0000
Message-ID: <295641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295641
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/a0906f14161a5c5792e9883117b9471f5bf6df72/pkgs/applications/editors/vscode/extensions/default.nix#L1870

I live on nixpkgs-unstable and this gives me an error:
```
error: hash mismatch in fixed-output derivation '/nix/store/y3wzvsymir60ydkrw81s4mndplfxjgvv-github-copilot-chat.zip.drv':
         specified: sha256-4ArWVFko2T6ze/i+HTdXAioWC7euWCycDsQxFTrEtUw=
            got:    sha256-v9RS+pEEQzq2t0EY/gVTTfIwRlGmIuIq2qCockDpsn8=
```
cc @Laurent2916

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295641
