From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_sile:_0.15.7_=E2=86=92_0.15.8?=
Date: Sat, 14 Dec 2024 20:57:49 +0000
Message-ID: <364873.c2543342619@nixpkgs.nixlore.dev>
In-Reply-To: <364873@nixpkgs.nixlore.dev>
References: <364873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364873#issuecomment-2543342619
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but somehow it's using generated code from the system that built the source tarball instead of the configure-time discovered values.

I suspect that something is not done correct when the release tarball is generated on a Linux machine, and then it is being extracted on a Darwin machine.

> I'm still working on it. We can either put this on hold or mark it as still broken on Darwin.

That sounds like a hard issue to debug. I'd still mark it as broken for now, and you can keep debugging this via a private nixpkgs checkout on your macOS.
