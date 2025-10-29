From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsCross.mingwW64.abseil-cpp` and `pkgsCross.mingw32.abseil-cpp`
Date: Wed, 29 Oct 2025 03:02:28 +0000
Message-ID: <338152.c3459434199@nixpkgs.nixlore.dev>
In-Reply-To: <338152@nixpkgs.nixlore.dev>
References: <338152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338152#issuecomment-3459434199
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue.
Seems related to the fact that `libpthread-stubs` is just not available on the windows platform.
