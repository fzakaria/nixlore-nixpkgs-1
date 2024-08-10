From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: 0.1.7 -> 0.1.8
Date: Sat, 10 Aug 2024 17:23:41 +0000
Message-ID: <333708.rc1712678284@nixpkgs.nixlore.dev>
In-Reply-To: <333708.patch.0f820a65e286@nixpkgs.nixlore.dev>
References: <333708@nixpkgs.nixlore.dev> <333708.patch.0f820a65e286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333708#discussion_r1712678284
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -20,19 +20,20 @@
> [...]
> +  version = "0.1.8";
>  
>    src = fetchFromGitHub {
>      owner = "YaLTeR";
>      repo = "niri";
> -    rev = "v${version}";
> -    hash = "sha256-EdlOGL9RdO77HnZxv2UpPwrJdFH8qPrPSRtkBBV167s=";
> +    rev = "refs/tags/v${version}";

Why are we changing this? Is there a clear benefit?
