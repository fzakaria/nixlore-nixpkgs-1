From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hobbes: 0-unstable-2023-06-03 -> 0-unstable-2025-04-23
Date: Tue, 13 May 2025 21:48:54 +0000
Message-ID: <406803.rc2087683581@nixpkgs.nixlore.dev>
In-Reply-To: <406803.rc2087672123@nixpkgs.nixlore.dev>
References: <406803@nixpkgs.nixlore.dev> <406803.rc2087672123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406803#discussion_r2087683581
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hobbes/package.nix b/pkgs/by-name/ho/hobbes/package.nix
> @@ -14,34 +13,20 @@
> [...]
> -    # fix build for LLVM-12+
> -    # https://github.com/morganstanley/hobbes/pull/452
> -    (fetchpatch {
> -      name = "include-cstdint.patch";
> -      url = "https://github.com/morganstanley/hobbes/commit/924b71fca06c61e606792cc8db8521fb499d4237.patch";
> -      hash = "sha256-/VsWtTYc3LBOnm4Obgx/MOqaaWZhUc8yzmkygtNz+mY=";
> -    })
> +  CXXFLAGS = [

I _guess_.. if you want it for the neatness. It all gets squashed to a string anyway :shrug:
