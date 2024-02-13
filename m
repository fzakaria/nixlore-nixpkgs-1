From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Tue, 13 Feb 2024 09:17:39 +0000
Message-ID: <285233.c1940865969@nixpkgs.nixlore.dev>
In-Reply-To: <285233@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#issuecomment-1940865969
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting. Can you post the PDF? I would guess that it's not entirely valid and gets misdetected.

unfortunately, no, it's a bank statement. i just tested about 30 PDFs from the public internet and they all identify correctly. on the other hand, i tested another 3 pdfs from my bank over the years, and they all mis-identify without `mimetype`. metadata says the faulty pdfs were created by [OpenText Exstream Version 16.4.11 64-bit](https://www.opentext.com/products/ccm-software), FWIW.
