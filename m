From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {llvm,triton-llvm}: fix nondeterministic hang
Date: Tue, 25 Mar 2025 03:01:19 +0000
Message-ID: <392651.rc2011213086@nixpkgs.nixlore.dev>
In-Reply-To: <392651.r2712178619@nixpkgs.nixlore.dev>
References: <392651@nixpkgs.nixlore.dev> <392651.r2712178619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392651#discussion_r2011213086
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/llvm-exegesis-timeout.patch b/pkgs/development/compilers/llvm/common/llvm/llvm-exegesis-timeout.patch
> @@ -0,0 +1,27 @@
> [...]
> +---
> + llvm/test/tools/llvm-exegesis/lit.local.cfg | 3 ++-
> + 1 file changed, 2 insertions(+), 1 deletion(-)
> +
> +diff --git a/llvm/test/tools/llvm-exegesis/lit.local.cfg b/llvm/test/tools/llvm-exegesis/lit.local.cfg
> +index a51a2d73442fa..8b7c13f5eb1b6 100644
> +--- a/llvm/test/tools/llvm-exegesis/lit.local.cfg
> ++++ b/llvm/test/tools/llvm-exegesis/lit.local.cfg

Remove `llvm/` so the patch applies.
