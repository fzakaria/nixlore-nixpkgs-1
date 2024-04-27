From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.libcxx: include libcxxabi within libcxx
Date: Sat, 27 Apr 2024 10:50:55 +0000
Message-ID: <307184.c2080449952@nixpkgs.nixlore.dev>
In-Reply-To: <307184@nixpkgs.nixlore.dev>
References: <307184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307184#issuecomment-2080449952
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I sent this to master rather than staging on the understanding that it should be reasonable to do this for `pkgsStatic.pkgsLLVM`, which is likely broken without this change anyway.

One thing I've not considered in the above is if there is some other static platform where it is legitimate to combine libc++ with a different ABI other than libc++abi - I guess in that case you actually don't want c++abi included within libc++. If anyone has any thoughts as to whether that could be problematic.
