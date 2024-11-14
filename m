From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add avs2/3 options
Date: Thu, 14 Nov 2024 19:52:51 +0000
Message-ID: <337010.rc1842811445@nixpkgs.nixlore.dev>
In-Reply-To: <337010.rc1822663957@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev> <337010.rc1822663957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010#discussion_r1842811445
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xavs2/package.nix b/pkgs/by-name/xa/xavs2/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    owner = "pkuvcl";
> +    repo = "xavs2";
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-4w/WTXvRQbohKL+YALQCCYglHQKVvehlUYfitX/lLPw=";
> +  };
> +
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    # Fixes compile error on darwin

Did not check that.
