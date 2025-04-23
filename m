From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv: cannot run 32 bit binary, misses /lib/ld-linux.so.2
Date: Wed, 23 Apr 2025 08:00:41 +0000
Message-ID: <400908.c2823408142@nixpkgs.nixlore.dev>
In-Reply-To: <400908@nixpkgs.nixlore.dev>
References: <400908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400908#issuecomment-2823408142
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fast response! Adding `glibc` to either `targetPkgs` or `multiPkgs` does not help though, I still don't have the 32bit loader.

What helps though is adding `glibc_multi` to any of those. I don't even know how I came up with the `_multi` suffix (might have read about it yesterday somewhere before creating the issue). Are there any docs on this? Should it go into `targetPkgs` or `multiPkgs` or is there no difference for this use case?
