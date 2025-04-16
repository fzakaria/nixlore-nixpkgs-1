From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swift_5.8_=E2=86=92_6?=
Date: Wed, 16 Apr 2025 02:21:10 +0000
Message-ID: <343210.c2808036408@nixpkgs.nixlore.dev>
In-Reply-To: <343210@nixpkgs.nixlore.dev>
References: <343210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343210#issuecomment-2808036408
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would make them harder, since it would mean continuing to maintain a separate divergent LLVM package that nobody wants to deal with, and prevent splitting the derivation up to not take many hours to build.

I would say make a patch file with apple changes then apply it on a specific version of llvm. But one problem is maintaining the huge patch of ahead changes and making an update script that can update the patch would be quite difficult.
