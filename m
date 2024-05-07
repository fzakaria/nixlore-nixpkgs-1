From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goldendict-ng: 24.01.22 -> 24.05.05
Date: Tue, 07 May 2024 19:24:04 +0000
Message-ID: <309394.rc1592958945@nixpkgs.nixlore.dev>
In-Reply-To: <309394.patch.58132358f924@nixpkgs.nixlore.dev>
References: <309394@nixpkgs.nixlore.dev> <309394.patch.58132358f924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309394#discussion_r1592958945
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

Are you sure of this hash? I had to change it to `sha256-XMsbI5qqDsunMLlzg8f5aaY+PY6NzO9UMN+Oy1Bt5ls=` on my end to make it work.
