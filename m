From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Wed, 18 Dec 2024 14:32:30 +0000
Message-ID: <354755.rc1890338819@nixpkgs.nixlore.dev>
In-Reply-To: <354755.patch.f9c27d12ca47@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev> <354755.patch.f9c27d12ca47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#discussion_r1890338819
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
> @@ -2,26 +2,43 @@
> [...]
>              shift
>              after=$after${after:+':'}$1
>              ;;
>      esac
> +
>      shift
>    done
> +

[nit] these whitespace changes should be a commit on their own, because they're not part of the change being made here.
