From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.ocrmypdf: 16.5.0 -> 16.6.2
Date: Wed, 30 Oct 2024 23:41:39 +0000
Message-ID: <352270.c2448678974@nixpkgs.nixlore.dev>
In-Reply-To: <352270@nixpkgs.nixlore.dev>
References: <352270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352270#issuecomment-2448678974
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks paperless-ngx's test `src/paperless_tesseract/tests/test_parser.py::TestParser.test_signed`:
```
documents.parsers.ParseError: DigitalSignatureError: Input PDF has a digital signature. OCR would alter the document, invalidating the signature.
```
@leona-ya @SuperSandro2000 @erikarvstedt
