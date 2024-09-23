From: "Sh0g0-1758" <Sh0g0-1758@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alive2: init at 0-unstable-2024-09-23
Date: Mon, 23 Sep 2024 14:34:47 +0000
Message-ID: <341643.rc1771579436@nixpkgs.nixlore.dev>
In-Reply-To: <341643.rc1766701984@nixpkgs.nixlore.dev>
References: <341643@nixpkgs.nixlore.dev> <341643.rc1766701984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341643#discussion_r1771579436
X-GitHub-Login: Sh0g0-1758
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alive2/package.nix b/pkgs/by-name/al/alive2/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    sed -i '/GIT_/d' CMakeLists.txt
> +  '';
> +
> +  preBuild = ''
> +    mkdir -p build
> +    export ALIVE2_HOME=$PWD
> +    export LLVM2_HOME=$PWD/${llvm_18}
> +    export LLVM2_BUILD=$LLVM2_HOME/build

done.
