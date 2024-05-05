From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] root: enable `clad` for automatic differentiation and clean CMake flags
Date: Sun, 05 May 2024 21:02:29 +0000
Message-ID: <308497.c2094949484@nixpkgs.nixlore.dev>
In-Reply-To: <308497@nixpkgs.nixlore.dev>
References: <308497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308497#issuecomment-2094949484
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, it's super great that the package is built with `builtin_llvm=OFF` here :+1: That will be interesting with ROOT 6.32, which used LLVM 16 instead of 13. I'm curious if it will work!
