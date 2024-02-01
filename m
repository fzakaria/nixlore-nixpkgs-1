From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix clang OpenMP build of openblas and suitesparse
Date: Thu, 01 Feb 2024 20:23:52 +0000
Message-ID: <264194.c1922174794@nixpkgs.nixlore.dev>
In-Reply-To: <264194@nixpkgs.nixlore.dev>
References: <264194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264194#issuecomment-1922174794
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased. Also fixed the `10.rebuild-linux: 101-500 ` on GCC (`suitesparse` `openmp` should have been conditional on `clang`).
