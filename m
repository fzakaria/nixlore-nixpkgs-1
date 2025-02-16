From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shards: 0.17.4 -> 0.19.1; migrate to pkgs/by-name
Date: Sun, 16 Feb 2025 14:58:04 +0000
Message-ID: <380841.rc1957345958@nixpkgs.nixlore.dev>
In-Reply-To: <380841.patch.24f4b08c0bd2@nixpkgs.nixlore.dev>
References: <380841@nixpkgs.nixlore.dev> <380841.patch.24f4b08c0bd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380841#discussion_r1957345958
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8257,7 +8257,7 @@ with pkgs;
>      haskellPackages.shake;
>  
>    inherit (callPackage ../development/tools/build-managers/shards { })
> -    shards_0_17

Should edit `aliases.nix` as well since we're removing the `shards_0_17` package. Maybe something like [what I did](https://github.com/NixOS/nixpkgs/pull/381772/commits/0b17409d09c61f8652389f9288ad37df95dddea2#diff-29ed0f5fda84c91253503c1664d60a194a324e29518d472adf846f30b8db52e3R251) for crystal
