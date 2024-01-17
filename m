From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.pkgsStatic.stdenv
Date: Wed, 17 Jan 2024 18:46:45 +0000
Message-ID: <281596.c1896434780@nixpkgs.nixlore.dev>
In-Reply-To: <281596@nixpkgs.nixlore.dev>
References: <281596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281596#issuecomment-1896434780
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.mingwW64.pkgsStatic.stdenv.targetPlatform.config` is `"x86_64-w64-windows-gnu"` for some reason, unlike `pkgsCross.mingwW64.stdenv.targetPlatform.config` which is `"x86_64-w64-mingw32"` as expected.
