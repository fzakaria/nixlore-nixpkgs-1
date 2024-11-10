From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qqmusic: init at 1.1.5
Date: Sun, 10 Nov 2024 07:18:05 +0000
Message-ID: <312961.rc1835608064@nixpkgs.nixlore.dev>
In-Reply-To: <312961.rc1607856603@nixpkgs.nixlore.dev>
References: <312961@nixpkgs.nixlore.dev> <312961.rc1607856603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312961#discussion_r1835608064
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    makeWrapper $out/opt/qqmusic $out/bin/qqmusic \
> +      --argv0 "qqmusic" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath libraries}"
> +
> +    # Hex patch
> +    # 1. Fix orphaned processes
> +    # 2. Fix search
> +    local _subst="

I removed the hex patch for now. The app itself still works fine.
