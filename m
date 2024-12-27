From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 27 Dec 2024 15:58:53 +0000
Message-ID: <365057.c2563828866@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2563828866
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The question is what they need to check it for. If it’s for the unwinding library, we should have a field for that too. If it’s about the C++ library, we should have a field for that too. If we continue to treat “LLVM toolchain” as a monolithic thing, then we won’t be able to vary these separate fields coherently, and we’ll continue to have issues with Darwin, so introducing these new attributes brings no real benefit.
