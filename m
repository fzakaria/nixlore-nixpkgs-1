From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.blosc2: mark broken on darwin platform
Date: Wed, 09 Jul 2025 09:28:16 +0000
Message-ID: <423645.c3051869182@nixpkgs.nixlore.dev>
In-Reply-To: <423645@nixpkgs.nixlore.dev>
References: <423645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423645#issuecomment-3051869182
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried both (3.5.0 and 3.5.1). My local machine (Mac mini) stuck at some pytest check.
```
tests/ndarray/test_lazyexpr_fields.py .................................. [ 26%]
........................................................................ [ 27%]
..................................
```
