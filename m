From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler_rt: Fix version tests for git
Date: Thu, 14 Nov 2024 04:20:08 +0000
Message-ID: <354471.c2475383034@nixpkgs.nixlore.dev>
In-Reply-To: <354471@nixpkgs.nixlore.dev>
References: <354471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354471#issuecomment-2475383034
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tests.cc-wrapper.llvmTests.llvmPackages_19.libcxx` fails due to `mktemp` not being found, `tests.cc-wrapper.supported` fails with no output.
