From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: unify version for all platforms but Darwin
Date: Sat, 21 Sep 2024 20:44:53 +0000
Message-ID: <343245.c2365314742@nixpkgs.nixlore.dev>
In-Reply-To: <343245@nixpkgs.nixlore.dev>
References: <343245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343245#issuecomment-2365314742
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FreeBSD simply has a standing development task of "update the vendored llvm to the latest version". It was LLVM 16 when FreeBSD 14.0 released in Nov. '23 and it was LLVM 18 when FreeBSD 14.1 release in June '24.

To be clear, I think that we as package maintainers should do whatever is simplest for us, and I'm personally of the belief that maintaining the least number of LLVM versions and tweaking the FreeBSD build to adapt will be easier than maintaining more LLVM versions and having an easier FreeBSD build.
