From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC wrapper makes specifying some -march values for MIPS impossible
Date: Mon, 04 Mar 2024 13:17:01 +0000
Message-ID: <290621.c1976561630@nixpkgs.nixlore.dev>
In-Reply-To: <290621@nixpkgs.nixlore.dev>
References: <290621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290621#issuecomment-1976561630
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, this seems to be the way.

I didn't realize the MIPS cross toolchain examples were limited to only MIPS R2 processors, but they indeed are, which is a little unintuitive given their fairly generic-sounding names. So this isn't really a bug.
