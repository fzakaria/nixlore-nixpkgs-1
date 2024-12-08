From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luci-go: init at 0-unstable-2024-10-31
Date: Sun, 08 Dec 2024 19:25:52 +0000
Message-ID: <362006.rc1875022372@nixpkgs.nixlore.dev>
In-Reply-To: <362006.rc1872374469@nixpkgs.nixlore.dev>
References: <362006@nixpkgs.nixlore.dev> <362006.rc1872374469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362006#discussion_r1875022372
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luci-go/package.nix b/pkgs/by-name/lu/luci-go/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +      ];
> +    in
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
> +
> +  meta = with lib; {
> +    description = ''
> +      LUCI services and tools in Go which is part of Chromium infra
> +    '';

Thanks. What's the advantage? Don't really like over-long lines.
