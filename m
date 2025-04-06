From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: add outputCheck for llvmPackages.llvm.lib
Date: Sun, 06 Apr 2025 11:40:28 +0000
Message-ID: <396419.c2781379475@nixpkgs.nixlore.dev>
In-Reply-To: <396419@nixpkgs.nixlore.dev>
References: <396419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396419#issuecomment-2781379475
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we avoid that somehow? We could for example not build any postgresql_jit or postgresqlJitPackages stuff on hydra. postgresql_jit and friends are only simple "link stuff together" derivations anyway and it would be enough to do that locally when you need them. WDYT, @Ma27?

The only thing on top is the buildEnv part to put the jit library back in, right? If so, I agree.
