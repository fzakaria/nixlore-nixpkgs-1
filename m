From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cc-wrapper: add support for `shadowstack` hardening flag
Date: Mon, 15 Jul 2024 19:45:42 +0000
Message-ID: <326819.c2229256827@nixpkgs.nixlore.dev>
In-Reply-To: <326819@nixpkgs.nixlore.dev>
References: <326819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326819#issuecomment-2229256827
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh... but before you go for the rebuild you could also try adding `export GLIBC_TUNABLES=glibc.cpu.x86_shstk=permissive` to the `preCheck` phase of LLVM's build?
