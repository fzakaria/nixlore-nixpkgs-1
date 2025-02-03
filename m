From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catboost: use llvm 14 for cuda
Date: Mon, 03 Feb 2025 07:14:10 +0000
Message-ID: <333562.c2630144464@nixpkgs.nixlore.dev>
In-Reply-To: <333562@nixpkgs.nixlore.dev>
References: <333562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333562#issuecomment-2630144464
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've brought up the CUDA 11 thing with upstream - https://github.com/catboost/catboost/issues/2755. I don't consider it a blocker for this PR. I'm mainly worried about getting things off LLVM 12.
