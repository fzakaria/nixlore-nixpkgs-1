From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Sun, 29 Jun 2025 20:24:28 +0000
Message-ID: <365057.rc2173904749@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc2173903091@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc2173903091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r2173904749
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -82,6 +82,12 @@ rec {
> [...]
>      useAndroidPrebuilt = false;
>      useLLVM = true;
> +    cc = "clang";
> +    bintools = "llvm";
> +    cxxlib = "libcxx";
> +    cxxrtlib = "libcxxabi";
> +    unwindlib = "libunwind";
> +    rtlib = "compiler-rt";

It's necessary for eval to work.
