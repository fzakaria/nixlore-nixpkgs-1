From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: otb (OTBMosaicHeaderTest1.cxx.o)
Date: Wed, 04 Jun 2025 07:48:22 +0000
Message-ID: <413822.c2938981518@nixpkgs.nixlore.dev>
In-Reply-To: <413822@nixpkgs.nixlore.dev>
References: <413822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413822#issuecomment-2938981518
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git bisect is blaming this commit
```
bb3d46c9943623f078d3fcd46a336b3c5d9346c0 is the first bad commit
commit bb3d46c9943623f078d3fcd46a336b3c5d9346c0
Author: qbisi <qbisicwate@gmail.com>
Date:   Sat May 24 21:13:58 2025 +0800

    c-blosc2: add cmake-config and propagate buildInputs
```
