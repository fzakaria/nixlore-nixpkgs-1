From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: link circt-llvm headers and libs to circt install dir
Date: Tue, 19 Dec 2023 03:14:55 +0000
Message-ID: <274755.c1862039699@nixpkgs.nixlore.dev>
In-Reply-To: <274755@nixpkgs.nixlore.dev>
References: <274755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274755#issuecomment-1862039699
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if i'm not understanding it correctly, but I'm not quite sure if the libs and headers should be in `$out`. Does the user of chisel need the libs and headers? If it's only for dev purpose it maybe possible to just add `circt.llvm` as adependency when building chisel.
