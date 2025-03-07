From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: switch to openexr_3
Date: Fri, 07 Mar 2025 09:33:15 +0000
Message-ID: <375774.c2705965263@nixpkgs.nixlore.dev>
In-Reply-To: <375774@nixpkgs.nixlore.dev>
References: <375774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375774#issuecomment-2705965263
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(note: I didn't run nixpkgs-review again, I did test:
```
❯ NIXPKGS_ALLOW_UNFREE=1 nom-build  -I nixpkgs=. --expr "with import <nixpkgs> {}; (opencv.override { enableIpp = true; enableUnfree = true; enablePython = true; enableGtk3 = true; enableGtk2 = true; enableVtk = true; enableTesseract = true; enableTbb = true; enableOvis = true; enableGPhoto2 = true; enableDC1394 = true; enableDocs = true;})"

```
