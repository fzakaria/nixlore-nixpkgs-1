From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goldendict-ng: 24.01.22 -> 24.05.05
Date: Tue, 07 May 2024 19:43:49 +0000
Message-ID: <309394.rc1592977677@nixpkgs.nixlore.dev>
In-Reply-To: <309394.rc1592958945@nixpkgs.nixlore.dev>
References: <309394@nixpkgs.nixlore.dev> <309394.rc1592958945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309394#discussion_r1592977677
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/goldendict-ng/default.nix b/pkgs/applications/misc/goldendict-ng/default.nix
> @@ -31,13 +31,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "xiaoyifang";
>      repo = "goldendict-ng";
> -    rev = "v${finalAttrs.version}-LoongYear.3dddb3be";
> -    hash = "sha256-+OiZEkhNV06fZXPXv9zDzgJS5M3isHlcOXee3p/ejpw=";
> +    rev = "v${finalAttrs.version}-LiXia.ecd1138c";
> +    hash = "sha256-C/0FUFLE3R+tZyCL88BiSFOHPTanILD/fIIQ/OQBSfk=";

Strange, I have to set the `sha256-XMsbI5qqDsunMLlzg8f5aaY+PY6NzO9UMN+Oy1Bt5ls=` on my  [23.11-based overlay](https://github.com/michojel/NixOS/blob/4b3a20b/overlays/goldendict-ng.nix#L14).
But `nixpkgs-review pr 309394` works with your hash and the same is produced by `nix-prefetch-git https://github.com/xiaoyifang/goldendict-ng --rev v24.05.05-LiXia.ecd1138c`.
