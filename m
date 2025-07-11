From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] electron{-source,-bin,-chromedriver}: updates
Date: Fri, 11 Jul 2025 13:39:43 +0000
Message-ID: <422423.rc2200779040@nixpkgs.nixlore.dev>
In-Reply-To: <422423.patch.6b8b928d24a1@nixpkgs.nixlore.dev>
References: <422423@nixpkgs.nixlore.dev> <422423.patch.6b8b928d24a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422423#discussion_r2200779040
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
> @@ -23,35 +23,35 @@
> [...]
> +            "aarch64-linux": "0e84759948f590538e7e0a00eafd128d68c9d3572b0cce0a8758a78a79de6e86",
> +            "armv7l-linux": "94c5a1f3aec2cf72f5df820e8aa7d3e6fb5945bd6b75451ffef1efd08fa074aa",
> +            "headers": "09808hmprjpm33h5lx739i1yllwqy89n62ycaxrh6w42sncb2gm9",
> +            "x86_64-darwin": "93d60bd40a9b41f126ab04442a1781ccdb7934d012d8606cfdebe059d922e308",
> +            "x86_64-linux": "27b4efb0d86a628407716268c2b4057c7b695390bd121f500c0daaea2e6c9af5"
>          },
> -        "version": "36.6.0"
> +        "version": "36.7.1"

36.7.1 has been yeeted?
curl: (22) The requested URL returned error: 404
on https://github.com/electron/electron/archive/refs/tags/v36.7.1.tar.gz
