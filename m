From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Thu, 19 Dec 2024 09:37:08 +0000
Message-ID: <354137.rc1891447301@nixpkgs.nixlore.dev>
In-Reply-To: <354137.rc1834634638@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.rc1834634638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r1891447301
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/cygwin/after-autogen.patch b/pkgs/os-specific/windows/cygwin/after-autogen.patch

Why copied and not fetched?  If you used fetchpatch you could even use `extraPrefix` to make it so you can just put it in `patches`.
