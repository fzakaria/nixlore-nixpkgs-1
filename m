From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.llvm-ffi: dynamically pick LLVM version
Date: Thu, 04 Jan 2024 12:37:44 +0000
Message-ID: <278678.c1877030989@nixpkgs.nixlore.dev>
In-Reply-To: <278678@nixpkgs.nixlore.dev>
References: <278678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278678#issuecomment-1877030989
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are not binding it to the most recent LLVM version. We are simply dispatching to the LLVM version matching the major version of llvm-ffi. I. e. the update to LLVM 17 will only happen when you release llvm-ffi `== 17.*`.
