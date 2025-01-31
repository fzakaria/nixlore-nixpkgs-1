From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-xtensa-lx106-embedded-8: init
Date: Fri, 31 Jan 2025 14:28:10 +0000
Message-ID: <375185.c2627485587@nixpkgs.nixlore.dev>
In-Reply-To: <375185@nixpkgs.nixlore.dev>
References: <375185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375185#issuecomment-2627485587
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * the binary gcc version 8 release from espressif should be ported first (with gdb if possible, without if not)
> 
> * compiled from source gcc version 13 as in Debian could be ported afterwords

nixpkgs is not a dumpster, if we are to package something, I'd prefer we do it properly, there's nothing stopping you from using this package out-of-tree via flakes or something for now. I'll take sometime to investigate building it from source as a courtesy.
