From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Fri, 08 Nov 2024 16:02:44 +0000
Message-ID: <354137.rc1834634638@nixpkgs.nixlore.dev>
In-Reply-To: <354137.patch.4ecdadfa9ae8@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.patch.4ecdadfa9ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r1834634638
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/cygwin/after-autogen.patch b/pkgs/os-specific/windows/cygwin/after-autogen.patch

Could we instead patch `configure.ac` and regen with `autoreconfHook`?
