From: "baduhai" <baduhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cemu: 2.0-65 -> 2.0-66, pin imgui 1.90.1
Date: Sat, 02 Mar 2024 23:16:26 +0000
Message-ID: <289867.c1974938039@nixpkgs.nixlore.dev>
In-Reply-To: <289867@nixpkgs.nixlore.dev>
References: <289867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289867#issuecomment-1974938039
X-GitHub-Login: baduhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cemu might compile and even run on aarch64, but as far as I know, games don't run on aarch64 due to cemu's powerpc to x86 translator. See more here: https://wiki.cemu.info/wiki/Roadmap#LLVM_as_a_CPU_JIT_backend
