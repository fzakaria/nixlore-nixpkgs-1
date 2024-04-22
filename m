From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] rocmPackages: use compressed device binaries to save space
Date: Mon, 22 Apr 2024 06:22:13 +0000
Message-ID: <305920.c2068578339@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920#issuecomment-2068578339
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get why LLVM tests are failing, so I commented it off. Clang tests are also failing due to a weird error I'm still investigating, but at least it breaks on clang offload bundler changes so I have a sense of where to look at. I'm completely clueless as to why the LLVM tests are failing, so I'd appreciate some help on that.
