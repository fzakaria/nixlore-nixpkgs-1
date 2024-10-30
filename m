From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add avs2/3 options
Date: Wed, 30 Oct 2024 14:20:38 +0000
Message-ID: <337010.rc1822744027@nixpkgs.nixlore.dev>
In-Reply-To: <337010.rc1822660825@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev> <337010.rc1822660825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010#discussion_r1822744027
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davs2/package.nix b/pkgs/by-name/da/davs2/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "out"
> +    "lib"
> +    "dev"
> +  ];
> +
> +  nativeBuildInputs = [
> +    nasm
> +    pkgsBuildBuild.binutils-unwrapped

It's only required in configure: https://github.com/pkuvcl/davs2/blob/b41cf117452e2d73d827f02d3e30aa20f1c721ac/build/linux/configure#L926
