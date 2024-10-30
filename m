From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add avs2/3 options
Date: Wed, 30 Oct 2024 16:35:44 +0000
Message-ID: <337010.rc1823003555@nixpkgs.nixlore.dev>
In-Reply-To: <337010.rc1822663957@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev> <337010.rc1822663957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010#discussion_r1823003555
X-GitHub-Login: emilazy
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

Are you sure this is Darwin and not Clang?
