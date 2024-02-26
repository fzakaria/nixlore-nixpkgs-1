From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improve mingw support sdl2
Date: Mon, 26 Feb 2024 19:03:03 +0000
Message-ID: <289993.c1964958150@nixpkgs.nixlore.dev>
In-Reply-To: <289993@nixpkgs.nixlore.dev>
References: <289993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289993#issuecomment-1964958150
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a dependee PR that makes the commit message part `ffmpeg will fail to compile without this change` actually true? (Because `nix-build -A pkgsCross.mingw32.ffmpeg` throws eval errors before and after this PR.)

Yes. This is one of many dependencies of ffmpeg that will cause the ffmpeg mingw32 build to fail. See https://github.com/seanybaggins/qt-package-overalys for the packages that I have been upstreaming. Note that I have not done a PR to make changes to ffmpeg. The build error that you are likely seeing is because ffmpeg has not been marked to have windows support.
