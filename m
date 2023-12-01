From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qrcode (on Darwin?)
Date: Fri, 01 Dec 2023 17:15:20 +0000
Message-ID: <271439.c1836486163@nixpkgs.nixlore.dev>
In-Reply-To: <271439@nixpkgs.nixlore.dev>
References: <271439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271439#issuecomment-1836486163
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch. OK, on Linux it breaks with `clang16Stdenv` too, at least (not with default `gcc` `stdenv` or `gcc13stdenv` or `clangStdenv` yet)… If you tag me in a PR that applies that patch, I will definitely merge it (after letting OfBorg builds pass just to be sure I am not missing something); getting around to pushing your patch myself will take longer… (given I only use Linux, am DataMatrix-biased, and mostly use ZXing for QR-codes), but hopefully eventually I will get around to it.
