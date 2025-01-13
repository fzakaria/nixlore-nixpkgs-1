From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: use default configure script on windows
Date: Mon, 13 Jan 2025 15:54:39 +0000
Message-ID: <366922.c2587505590@nixpkgs.nixlore.dev>
In-Reply-To: <366922@nixpkgs.nixlore.dev>
References: <366922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366922#issuecomment-2587505590
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, MSYS2 apply this rather large patch (among others): [msys2/MINGW-packages@`28541f5`/mingw-w64-zlib/01-zlib-1.2.11-1-buildsys.mingw.patch](https://github.com/msys2/MINGW-packages/blob/28541f5804d02e076799484049a0fd366a494622/mingw-w64-zlib/01-zlib-1.2.11-1-buildsys.mingw.patch).

That does seem a more robust way of handling it. Any reason to not try that one out, @getchoo ?
