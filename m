From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfstudioviewer/pdfstudio2023: 2023.0.3->2023.0.4
Date: Sat, 01 Jun 2024 17:46:54 +0000
Message-ID: <287313.c2143528937@nixpkgs.nixlore.dev>
In-Reply-To: <287313@nixpkgs.nixlore.dev>
References: <287313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287313#issuecomment-2143528937
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 287313` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- pdfstudioviewer

  1 package built:

- pdfstudio2023
```
error: hash mismatch in fixed-output derivation '/nix/store/kiimadxnx5ll3dz5raiv3wh7amm2jss8-PDFStudioViewer_linux64.deb.drv':
         specified: sha256-oasYzPZU/wUQfxgjpgVruxPXX2kwejkFTQV2SN0E3wU=
            got:    sha256-HrIu2qCzFx51chW/J7iFPdLKdrZFHcWh2N5UpRHeI10=
```
