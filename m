From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.lldb: combine `out` and `lib` outputs on Darwin
Date: Wed, 10 Jul 2024 14:38:12 +0000
Message-ID: <325525.c2220695389@nixpkgs.nixlore.dev>
In-Reply-To: <325525@nixpkgs.nixlore.dev>
References: <325525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325525#issuecomment-2220695389
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I rather have LLDB just _not_ do this.

Oh yeah, that's probably preferable. I hope we can get the fix into LLVM 19 (probably not the initial release but a patch release).
