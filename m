From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: disable bundled llvm check
Date: Wed, 24 Apr 2024 21:03:38 +0000
Message-ID: <306319.rc1578518906@nixpkgs.nixlore.dev>
In-Reply-To: <306319.patch.b31cb6f9061a@nixpkgs.nixlore.dev>
References: <306319@nixpkgs.nixlore.dev> <306319.patch.b31cb6f9061a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306319#discussion_r1578518906
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/circt-llvm.nix b/pkgs/development/compilers/circt/circt-llvm.nix
> @@ -50,7 +50,7 @@
>        --replace "$out/bin/llvm-config" "$dev/bin/llvm-config" # patch path for llvm-config
>    '';
>  
> -  doCheck = true;
> +  doCheck = false;

Please add a comment about the justification.
