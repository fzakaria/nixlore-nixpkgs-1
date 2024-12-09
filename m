From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.windows.mingw_w64_pthreads
Date: Mon, 09 Dec 2024 04:43:52 +0000
Message-ID: <362550.c2526879890@nixpkgs.nixlore.dev>
In-Reply-To: <362550@nixpkgs.nixlore.dev>
References: <362550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362550#issuecomment-2526879890
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried compiling with the latest git head of mingw-w64. Specifically commit `f4bf2cf522d9d7da40c8d72079430c1214201ed1` as of today. It still presents the same compile issue. It seems unlikely that this has gone unnoticed by upstream for this long, as they claim to support both msvcrt and ucrt equally despite their move to ucrt as the default. I am out of ideas to pursue on figuring this out. Does anyone else who has touched on the MinGW toolchain have any ideas here?
