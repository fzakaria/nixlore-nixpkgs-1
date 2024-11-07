From: "tiagolobocastro" <tiagolobocastro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.pkgsStatic.stdenv
Date: Thu, 07 Nov 2024 11:23:06 +0000
Message-ID: <281596.c2461984264@nixpkgs.nixlore.dev>
In-Reply-To: <281596@nixpkgs.nixlore.dev>
References: <281596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281596#issuecomment-2461984264
X-GitHub-Login: tiagolobocastro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the difference between 
`pkgsCross.mingwW64.pkgsStatic.stdenv.targetPlatform.config`
and
`pkgsStatic.pkgsCross.mingwW64.stdenv.targetPlatform.config`
?
It seems the later does yield `x86_64-w64-mingw32`
