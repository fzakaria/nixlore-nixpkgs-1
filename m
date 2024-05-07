From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.gensim: unbreak with upstream patch
Date: Tue, 07 May 2024 05:03:02 +0000
Message-ID: <309734.c2097451303@nixpkgs.nixlore.dev>
In-Reply-To: <309734@nixpkgs.nixlore.dev>
References: <309734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309734#issuecomment-2097451303
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failures due to python3.12-smart-open-7.0.4 failing: https://hydra.nixos.org/build/258346134

Result of `nixpkgs-review pr 309734` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- python312Packages.bpemb
- python312Packages.bpemb.dist
- python312Packages.fuzzytm
- python312Packages.fuzzytm.dist
- python312Packages.gensim
- python312Packages.gensim.dist
- python312Packages.natasha
- python312Packages.natasha.dist
- python312Packages.navec
- python312Packages.navec.dist
- python312Packages.slovnet
- python312Packages.slovnet.dist

  12 packages built:

- python311Packages.bpemb
- python311Packages.bpemb.dist
- python311Packages.fuzzytm
- python311Packages.fuzzytm.dist
- python311Packages.gensim
- python311Packages.gensim.dist
- python311Packages.natasha
- python311Packages.natasha.dist
- python311Packages.navec
- python311Packages.navec.dist
- python311Packages.slovnet
- python311Packages.slovnet.dist
