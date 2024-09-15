From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-bidi: add missing dependency libiconv to fix darwin build
Date: Sun, 15 Sep 2024 21:58:39 +0000
Message-ID: <342149.c2351805440@nixpkgs.nixlore.dev>
In-Reply-To: <342149@nixpkgs.nixlore.dev>
References: <342149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342149#issuecomment-2351805440
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 342149` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python311Packages.xhtml2pdf
- python311Packages.xhtml2pdf.dist

  8 packages built:

- easyocr (python312Packages.easyocr)
- easyocr.dist (python312Packages.easyocr.dist)
- python311Packages.easyocr
- python311Packages.easyocr.dist
- python311Packages.python-bidi
- python311Packages.python-bidi.dist
- python312Packages.python-bidi
- python312Packages.python-bidi.dist
