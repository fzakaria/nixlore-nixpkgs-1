From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: unify version for all platforms but Darwin
Date: Fri, 20 Sep 2024 16:57:48 +0000
Message-ID: <343245.c2364142092@nixpkgs.nixlore.dev>
In-Reply-To: <343245@nixpkgs.nixlore.dev>
References: <343245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343245#issuecomment-2364142092
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main concern from the FreeBSD end is that I have kept the llvm version used by nixpkgs in line with the llvm version that is vendored im the FreeBSD source tree. I have no ideological issue with separating them version-wise, just noting that there may be some additional debugging/patching to deal with any yet-unknown expectations present in that codebase.
