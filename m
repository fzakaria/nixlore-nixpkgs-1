From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Fri, 08 Nov 2024 22:37:20 +0000
Message-ID: <354137.rc1835122260@nixpkgs.nixlore.dev>
In-Reply-To: <354137.rc1834634638@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.rc1834634638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r1835122260
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/cygwin/after-autogen.patch b/pkgs/os-specific/windows/cygwin/after-autogen.patch

Maybe. This was copied from Microsoft's [Windows-on-ARM-Experiments repository](https://github.com/Windows-on-ARM-Experiments/mingw-woarm64-build/blob/c50f0d8e7fdc531344a282ef58bd4eb653658b3f/patches/cygwin/0002-after-autogen.patch). Not sure why it was done that way.
