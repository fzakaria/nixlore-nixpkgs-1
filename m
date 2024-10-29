From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add avs2/3 options
Date: Tue, 29 Oct 2024 21:16:57 +0000
Message-ID: <337010.rc1821543635@nixpkgs.nixlore.dev>
In-Reply-To: <337010.rc1796215043@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev> <337010.rc1796215043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010#discussion_r1821543635
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davs2/package.nix b/pkgs/by-name/da/davs2/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-SUY3arrVsFecMcbpmQP0+4rtcSRfQc6pzxZDcEuMWPU=";
> +  };
> +
> +  preConfigure = ''
> +    ./version.sh
> +    cd build/linux
> +    export AS=nasm

Tried that but, then it complained about not finding the correct version of NASM
