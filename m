From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_18.{clang,libcxx}: Revert redundant openbsd patches
Date: Thu, 30 May 2024 07:11:52 +0000
Message-ID: <315790.c2138834299@nixpkgs.nixlore.dev>
In-Reply-To: <315790@nixpkgs.nixlore.dev>
References: <315790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315790#issuecomment-2138834299
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build llvmPackages_18.clang llvmPackages_18.libcxx tests.cc-wrapper.llvmTests.llvmPackages_18
