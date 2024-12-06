From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luci-go: init at 0-unstable-2024-10-31
Date: Fri, 06 Dec 2024 00:13:56 +0000
Message-ID: <362006.rc1872374244@nixpkgs.nixlore.dev>
In-Reply-To: <362006.rc1870924252@nixpkgs.nixlore.dev>
References: <362006@nixpkgs.nixlore.dev> <362006.rc1870924252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362006#discussion_r1872374244
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luci-go/package.nix b/pkgs/by-name/lu/luci-go/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "LUCI services and tools in Go";
> +    homepage = "https://chromium.googlesource.com/infra/luci/luci-go/";
> +    changelog = "https://chromium.googlesource.com/infra/luci/luci-go/+log?s=${commit}";
> +    license = with licenses; [ asl20 ];
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ gm6k ];

Not changed:

- remove `with lib` (style suggestion)
- replace list with single license
