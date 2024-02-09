From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hello: "`GLIBC_2.38' not found" when using LD_PRELOAD with the host system's libstdc++ (higher than nixpkgs')
Date: Fri, 09 Feb 2024 14:00:01 +0000
Message-ID: <287764.c1937002655@nixpkgs.nixlore.dev>
In-Reply-To: <287764@nixpkgs.nixlore.dev>
References: <287764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287764#issuecomment-1937002655
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has this issue been resolved? Because I still have problem launching applications in Nix Flakes on a Guix System.

- The issue of `DT_RUNPATH` having a lower priority than `LD_LIBRARY_PATH` has not been resolved yet.
- The issue of distributions potentially abusing the high-priority `LD_PRELOAD` and `LD_LIBRARY_PATH`... isn't suggestive of a solution?
- The general issue of magically always choosing the newest libc/libstdc++ hasn't been resolved

In which way exactly do applications from nix flakes fail to launch for you on that Guix system?
