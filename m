From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.clang: remove -nostdlibinc flag
Date: Fri, 03 Jan 2025 17:45:21 +0000
Message-ID: <370180.c2569597635@nixpkgs.nixlore.dev>
In-Reply-To: <370180@nixpkgs.nixlore.dev>
References: <370180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370180#issuecomment-2569597635
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy @GZGavinZhao I've updated the PR. Do you think this hack is an acceptable workaround to fix the build while https://github.com/NixOS/nixpkgs/pull/370435 is being prepared? This is the minimum change I could think of to unbreak the build.
