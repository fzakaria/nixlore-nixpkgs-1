From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goshs: init at 1.0.2
Date: Sun, 22 Dec 2024 13:35:40 +0000
Message-ID: <366872.rc1894935019@nixpkgs.nixlore.dev>
In-Reply-To: <366872.patch.8cfac770ffd3@nixpkgs.nixlore.dev>
References: <366872@nixpkgs.nixlore.dev> <366872.patch.8cfac770ffd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366872#discussion_r1894935019
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goshs/package.nix b/pkgs/by-name/go/goshs/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    description = "Simple, yet feature-rich web server written in Go";
> +    homepage = "https://goshs.de";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;
> +    # --- FAIL: TestGetIPv4Addr (0.00s)
> +    #     utils_test.go:62: route ip+net: no such network interface
> +    badPlatforms = lib.platforms.darwin;
> +    maintainers = with lib.maintainers; [ seiarotg ];

`maintainers = [ lib.maintainers.seiarotg ];`
