From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: disable tests on riscv64
Date: Wed, 03 Apr 2024 10:26:18 +0000
Message-ID: <300571.c2034182436@nixpkgs.nixlore.dev>
In-Reply-To: <300571@nixpkgs.nixlore.dev>
References: <300571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300571#issuecomment-2034182436
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that for now emulation is still the main way non-cross RISC-V packages are built, so I think this change makes sense. It should definitely be reverted at some point, and (#300621 as well)
