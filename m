From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Thu, 23 Jan 2025 17:48:20 +0000
Message-ID: <354755.rc1927418346@nixpkgs.nixlore.dev>
In-Reply-To: <354755.rc1890338819@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev> <354755.rc1890338819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#discussion_r1927418346
X-GitHub-Login: Patryk27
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

kk, done
