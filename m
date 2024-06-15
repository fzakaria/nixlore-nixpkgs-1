From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multipath-tools: 0.9.8 -> 0.9.9
Date: Sat, 15 Jun 2024 21:58:54 +0000
Message-ID: <319554.rc1641568151@nixpkgs.nixlore.dev>
In-Reply-To: <319554.patch.62d499af8f05@nixpkgs.nixlore.dev>
References: <319554@nixpkgs.nixlore.dev> <319554.patch.62d499af8f05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319554#discussion_r1641568151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/multipath-tools/default.nix b/pkgs/os-specific/linux/multipath-tools/default.nix
> @@ -22,23 +22,15 @@
> [...]
>      rev = "refs/tags/${version}";
> -    sha256 = "sha256-4cby19BjgnmWf7klK1sBgtZnyvo7q3L1uyVPlVoS+uk=";
> +    sha256 = "sha256-D2t1XsDa82m9JliL/i+68TZ/PKanXrtkN3w4gYrb/dM=";
>    };
>  
> -  patches = [
> -    # Backport build fix for musl libc 1.2.5
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
