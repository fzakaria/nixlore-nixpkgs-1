From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler_rt: Fix version tests for git
Date: Fri, 15 Nov 2024 09:22:10 +0000
Message-ID: <354471.c2478322315@nixpkgs.nixlore.dev>
In-Reply-To: <354471@nixpkgs.nixlore.dev>
References: <354471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354471#issuecomment-2478322315
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `tests.cc-wrapper.llvmTests.llvmPackages_19.libcxx` fails due to `mktemp` not being found, `tests.cc-wrapper.supported` fails with no output.

these were broken a month or so ago and should be fixed now with the recent staging-next merge.
