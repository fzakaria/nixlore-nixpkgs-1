From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.llvmPackages_19.compiler-rt
Date: Mon, 05 Aug 2024 22:25:47 +0000
Message-ID: <329838.c2270023373@nixpkgs.nixlore.dev>
In-Reply-To: <329838@nixpkgs.nixlore.dev>
References: <329838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329838#issuecomment-2270023373
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's reproducible by building `llvmPackages_git.compiler-rt-no-libc` at version `20.0.0-unstable-2024-07-28`:

Interesting, I wasn't using no-libc I think but I was doing it under pkgsLLVM and on aarch64-linux.

> Building version `19.0.0-unstable-2024-07-21` works fine:

That version doesn't look right.
