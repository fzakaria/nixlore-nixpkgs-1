From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] julia_110{,-bin}: 1.10.4 -> 1.10.8
Date: Sat, 25 Jan 2025 19:40:16 +0000
Message-ID: <361201.c2614077557@nixpkgs.nixlore.dev>
In-Reply-To: <361201@nixpkgs.nixlore.dev>
References: <361201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361201#issuecomment-2614077557
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's attempt another solution: reverting the offending commit. I don't know why changes to the llvm build system would affect the build of libunwind, but it is what it is.....
