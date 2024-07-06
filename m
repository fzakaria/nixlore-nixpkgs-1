From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}.llvm: use libcxx under llvm platform
Date: Sat, 06 Jul 2024 10:26:28 +0000
Message-ID: <324489.c2211731294@nixpkgs.nixlore.dev>
In-Reply-To: <324489@nixpkgs.nixlore.dev>
References: <324489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324489#issuecomment-2211731294
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I've always been under (apparently erroneous) impression that it's intentional that Nixpkgs makes llvm link libstdc++ on `linux-*`. I know it's important that all libstdc++ software loads the same libstdc++ version or that the most recent is loaded first, but what exactly is the abi compatibility situation between libstdc++ and libc??
