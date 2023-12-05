From: "Delta456" <Delta456@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: weekly.2023.44 -> 0.4.3
Date: Tue, 05 Dec 2023 21:13:15 +0000
Message-ID: <272219.rc1416283210@nixpkgs.nixlore.dev>
In-Reply-To: <272219.rc1416267837@nixpkgs.nixlore.dev>
References: <272219@nixpkgs.nixlore.dev> <272219.rc1416267837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272219#discussion_r1416283210
X-GitHub-Login: Delta456
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -1,20 +1,20 @@
> [...]
> -    version = "unstable-2023-10-30";
> +    version = "0.4.3";
>      src = fetchFromGitHub {
>        owner = "vlang";
>        repo = "vc";
> -      rev = "66b89ab916c13c5781753797d1f4ff08e427bb6b";
> -      hash = "sha256-5Y7/rlcoIHjbf79A1rqFysNFc5+p6CY09MRPQalo7Ak=";
> +      rev = "5e691a82c01957870b451e06216a9fb3a4e83a18";

> Maybe an upstream issue should be made requesting that ``v.c`` is tagged and releases are made to correspond with ``vlang``.

That is definitely a better idea.
