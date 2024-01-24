From: "elliottslaughter" <elliottslaughter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: drop LLVM11
Date: Wed, 24 Jan 2024 22:05:49 +0000
Message-ID: <283591.c1908992327@nixpkgs.nixlore.dev>
In-Reply-To: <283591@nixpkgs.nixlore.dev>
References: <283591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283591#issuecomment-1908992327
X-GitHub-Login: elliottslaughter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please be aware that if you remove LLVM 11, you will need to disable Terra on Linux ARM due to this outstanding issue: https://github.com/terralang/terra/issues/597

On every system other than Linux ARM, Terra can go up to LLVM 17 if needed, but the Linux ARM bug keeps that platform on LLVM 11.
