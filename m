From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: fix build with newer versions of clang
Date: Mon, 23 Oct 2023 01:00:49 +0000
Message-ID: <262659.c1774266547@nixpkgs.nixlore.dev>
In-Reply-To: <262659@nixpkgs.nixlore.dev>
References: <262659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262659#issuecomment-1774266547
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you able to test if there is any issues as a consequence of the llvm build on nixos too?

It shouldn’t affect standard Linux. I reworked the patch to check for clang and libc++, so it should work with `pkgsLLVM`, but cpio failed to build when I tried it (with LLVM 16).
