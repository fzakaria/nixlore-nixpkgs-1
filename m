From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: add shared libs and split llvm
Date: Tue, 05 Dec 2023 03:59:10 +0000
Message-ID: <271379.rc1414841780@nixpkgs.nixlore.dev>
In-Reply-To: <271379.rc1414735806@nixpkgs.nixlore.dev>
References: <271379@nixpkgs.nixlore.dev> <271379.rc1414735806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271379#discussion_r1414841780
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/circt-llvm.nix b/pkgs/development/compilers/circt/circt-llvm.nix
> @@ -0,0 +1,61 @@
> +{ stdenv
> +, cmake
> +, python3
> +, git
> +, ninja
> +, circt
> +, llvm
> +}:

done
