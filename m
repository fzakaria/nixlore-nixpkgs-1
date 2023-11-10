From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtx: unvendor hamlib
Date: Fri, 10 Nov 2023 23:43:42 +0000
Message-ID: <266355.c1806567456@nixpkgs.nixlore.dev>
In-Reply-To: <266355@nixpkgs.nixlore.dev>
References: <266355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266355#issuecomment-1806567456
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried a number of things to try and resolve but still not quite working, even tested the rc1 and rc2 of 2.7.0 same issues when building from git source. 

Tried adding cmake flags like the fedora spec does for their packaging but no change. Could it be an issue with the hardening of gcc in the stdenv, I know I get a ton of warnings for a lot of the c and fortran code during the build.

Reverted back to my old generation where the build came from the superbuild tarball and back to working. Strange stuff.
