From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: add shared libs and split llvm
Date: Mon, 11 Dec 2023 04:07:25 +0000
Message-ID: <271379.rc1421923768@nixpkgs.nixlore.dev>
In-Reply-To: <271379.rc1421776865@nixpkgs.nixlore.dev>
References: <271379@nixpkgs.nixlore.dev> <271379.rc1421776865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271379#discussion_r1421923768
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/circt-llvm.nix b/pkgs/development/compilers/circt/circt-llvm.nix
> @@ -0,0 +1,57 @@
> [...]
> +  version = circt.version;
> +  src = circt.src + /llvm;
> +
> +  requiredSystemFeatures = [ "big-parallel" ];
> +
> +  nativeBuildInputs = [ cmake ninja python3 ];
> +
> +  cmakeDir = "../llvm";

I see. Thanks!
I'll update this PR when the build finishes.
