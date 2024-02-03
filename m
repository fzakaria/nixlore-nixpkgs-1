From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] sbcl: remove patches, enable checks, allow overriding
Date: Sat, 03 Feb 2024 00:04:16 +0000
Message-ID: <262107.c1924922478@nixpkgs.nixlore.dev>
In-Reply-To: <262107@nixpkgs.nixlore.dev>
References: <262107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262107#issuecomment-1924922478
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops sorry, accidentally restarted the build (which loses logs…)

So, I build `sbcl` in commit  2c4c3e4cc14dd37f00cb11df111cad46b05236ca and this means derivation `/nix/store/qlhj70qazk5dvrihlxkq9kk2n631nl5y-sbcl-2.4.1.drv`, will report the result (in the CET-late-morning, I guess)

Go uses either `gccgo` or upstream binaries. (Just looked in their expressions)
