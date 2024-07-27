From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging-next] PHP 8.2 and 8.3 fixes for libxml2 2.13
Date: Sat, 27 Jul 2024 07:07:19 +0000
Message-ID: <330299.r2203132658@nixpkgs.nixlore.dev>
In-Reply-To: <330299@nixpkgs.nixlore.dev>
References: <330299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330299#pullrequestreview-2203132658
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The soap part is still failing on *-linux (ofBorg and locally).
```
> FAILED TEST SUMMARY
> ---------------------------------------------------------------------
> SOAP Bug #71610 - Type Confusion Vulnerability - SOAP / make_http_soap_request() [tests/bug71610.phpt]
> Bug #76348 (WSDL_CACHE_MEMORY causes Segmentation fault) [tests/bugs/bug76348.phpt]
```
