From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mupdf: 1.25.2 -> 1.25.3
Date: Thu, 23 Jan 2025 06:39:16 +0000
Message-ID: <376020.c2608978609@nixpkgs.nixlore.dev>
In-Reply-To: <376020@nixpkgs.nixlore.dev>
References: <376020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376020#issuecomment-2608978609
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pymupdf` tests are sad. Converting to draft:

```
python3.12-pymupdf> FAILED tests/test_pagedelete.py::test_deletion - TypeError: pdf_rearrange_pages2() missing 1 required positional argument: '...
python3.12-pymupdf> FAILED tests/test_pagedelete.py::test_3150 - TypeError: pdf_rearrange_pages2() missing 1 required positional argument: '...
python3.12-pymupdf> FAILED tests/test_textextract.py::test_3705 - TypeError: pdf_rearrange_pages2() missing 1 required positional argument: '...
```
