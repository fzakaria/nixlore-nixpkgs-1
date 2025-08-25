From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages: llvmPackages_19 -> llvmPackages_21
Date: Mon, 25 Aug 2025 14:52:15 +0000
Message-ID: <407738.c3220613456@nixpkgs.nixlore.dev>
In-Reply-To: <407738@nixpkgs.nixlore.dev>
References: <407738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407738#issuecomment-3220613456
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~For `llvmPackages_21.libclc`, I believe the `gnu-install-dirs` patch should be updated as the header install was removed: https://github.com/llvm/llvm-project/commit/a2b05761724e5243056988d9d6bf1a5a94715b74.~~

~~With [this commit](https://github.com/blenderfreaky/nixpkgs/commit/63d6648f2bb03f0fb0771734d833eff90adc10e2) applied on top of this branch it builds properly (with SPIRV manually updated to nightly to fix broken `spirv-llvm-translator`)~~

Resolved in #436446
