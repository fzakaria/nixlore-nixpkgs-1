From: "sayanarijit" <sayanarijit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xplr: 0.21.9 -> 1.0.0
Date: Fri, 02 May 2025 06:31:06 +0000
Message-ID: <402082.rc2071160956@nixpkgs.nixlore.dev>
In-Reply-To: <402082.rc2071067067@nixpkgs.nixlore.dev>
References: <402082@nixpkgs.nixlore.dev> <402082.rc2071067067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402082#discussion_r2071160956
X-GitHub-Login: sayanarijit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xplr/package.nix b/pkgs/by-name/xp/xplr/package.nix
> @@ -7,28 +7,23 @@
> [...]
>      TARGET_STRIP = "${stdenv.cc.targetPrefix}strip";
>    };
>  
> -  # error: linker `aarch64-linux-gnu-gcc` not found
> -  postPatch = ''
> -    rm .cargo/config
> -  '';
> -

cc @bhankas
