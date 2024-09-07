From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsCross.mingwW64.abseil-cpp` and `pkgsCross.mingw32.abseil-cpp`
Date: Sat, 07 Sep 2024 20:50:32 +0000
Message-ID: <338152.c2336435768@nixpkgs.nixlore.dev>
In-Reply-To: <338152@nixpkgs.nixlore.dev>
References: <338152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338152#issuecomment-2336435768
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was indeed able to reproduce the issue.

As far as I went (`abseil-cpp_202103`), the error is always present.
Hence, this is not a recent regression.
I am not familiar at all with this architecture and cross-compilation in general.

I was not able to find any interesting information online either.
