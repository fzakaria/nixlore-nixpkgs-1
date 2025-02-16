From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shards: 0.17.4 -> 0.19.1; migrate to pkgs/by-name
Date: Sun, 16 Feb 2025 22:30:09 +0000
Message-ID: <380841.rc1957430100@nixpkgs.nixlore.dev>
In-Reply-To: <380841.rc1957345958@nixpkgs.nixlore.dev>
References: <380841@nixpkgs.nixlore.dev> <380841.rc1957345958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380841#discussion_r1957430100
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

Doesn't seem resolved but not a blocker since I don't think anyone was using `shards_0_17` anyway
