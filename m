From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: otb (OTBMosaicHeaderTest1.cxx.o)
Date: Fri, 06 Jun 2025 05:16:37 +0000
Message-ID: <413822.c2948123577@nixpkgs.nixlore.dev>
In-Reply-To: <413822@nixpkgs.nixlore.dev>
References: <413822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413822#issuecomment-2948123577
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@daspk04](https://github.com/daspk04) maybe we can contact upstream otb to fix this problem by adopting patch in [#410844](https://github.com/NixOS/nixpkgs/pull/410844). The problem is how to reproduce the build failure and convince the developer that the issue actually exists.

@qbisi We can contact upstream but then have to have some idea what is causing the issue. As you mentioned it's because of file system listing. I have tested my system which is ext4 with no error but then @imincik is using ext4 and still gets error which is strange.
