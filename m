From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: allow building with ld.lld (for LTO)
Date: Thu, 10 Oct 2024 02:26:02 +0000
Message-ID: <344665.c2403791717@nixpkgs.nixlore.dev>
In-Reply-To: <344665@nixpkgs.nixlore.dev>
References: <344665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344665#issuecomment-2403791717
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to cross compile an x86_64-linux kernel on aarch64-linux using LLVM via `{ crossSystem = legacyPackages.aarch64-linux.lib.systems.examples.gnu64 // { useLLVM = true; linker = "lld"; }; }`.
