From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.bolt: init at 19.0.0-unstable-2024-07-08
Date: Thu, 25 Jul 2024 16:31:36 +0000
Message-ID: <326240.rc1691780879@nixpkgs.nixlore.dev>
In-Reply-To: <326240.rc1676792443@nixpkgs.nixlore.dev>
References: <326240@nixpkgs.nixlore.dev> <326240.rc1676792443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326240#discussion_r1691780879
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/bolt/default.nix b/pkgs/development/compilers/llvm/common/bolt/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  postPatch = ''
> +    cd bolt
> +  '';
> +
> +  outputs = [
> +    "out"
> +    "lib"

Had to keep `libbolt_rt_hugify.a` and `libbolt_rt_instr.a` since they're needed at runtime.
