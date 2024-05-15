From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 17:39:13 +0000
Message-ID: <311836.rc1602021661@nixpkgs.nixlore.dev>
In-Reply-To: <311836.rc1601215840@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.rc1601215840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1602021661
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/openbsd.patch b/pkgs/development/compilers/llvm/common/libcxx/openbsd.patch
> @@ -0,0 +1,127 @@
> [...]
> +
> +    - No indirect syscalls on OpenBSD
> +
> +    - Clock:
> +
> +      See https://lists.boost.org/boost-bugs/2015/07/41690.php and
> +      https://github.com/boostorg/log/commit/c98b1f459add14d5ce3e9e63e2469064601d7f71
> +      for a description of an analogou problem an fix for Boost.

(We'll be replacing this with `fetchpatch` of https://github.com/llvm/llvm-project/pull/92186)
