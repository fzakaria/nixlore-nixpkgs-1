From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add avs2/3 options
Date: Thu, 14 Nov 2024 22:14:30 +0000
Message-ID: <337010.rc1842951361@nixpkgs.nixlore.dev>
In-Reply-To: <337010.rc1823527533@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev> <337010.rc1823527533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010#discussion_r1842951361
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davs2/package.nix b/pkgs/by-name/da/davs2/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  '';
> +
> +  preConfigure = ''
> +    # Generate version.h
> +    ./version.sh
> +    cd build/linux
> +    export AS=${lib.getExe buildPackages.nasm}
> +  '';

Okay, that's wild. Please add a comment.
