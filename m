From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: riscv64-embedded fails to link anything, discovered as spike build failure
Date: Fri, 17 Nov 2023 04:04:21 +0000
Message-ID: <267859.c1815715475@nixpkgs.nixlore.dev>
In-Reply-To: <267859@nixpkgs.nixlore.dev>
References: <267859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267859#issuecomment-1815715475
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> riscv64-none-elf-gcc fails to link basic file. This breaks the build of spike. . You will see `riscv64-none-elf-ld: cannot find crt0.o: No such file or directory` `cannot find -lgloss: No such file or directory`

I think I know what this is.  Getting my builds caught up.
