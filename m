From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.mingw32 binaries with C++ fail to run: "libstdc++-6.dll failed to initialize
Date: Wed, 29 Jan 2025 16:42:16 +0000
Message-ID: <313114.c2622162300@nixpkgs.nixlore.dev>
In-Reply-To: <313114@nixpkgs.nixlore.dev>
References: <313114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313114#issuecomment-2622162300
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what fixed this

There's nothing in

https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+in%3Atitle+mingw+is%3Aclosed+sort%3Acreated-desc

https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+in%3Atitle+wine+is%3Aclosed+sort%3Acreated-desc+

gcc is 13 on 24.11 and 14 on unstable so could be that
