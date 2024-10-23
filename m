From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rain-bittorrent: init at 1.12.17
Date: Wed, 23 Oct 2024 19:57:15 +0000
Message-ID: <335455.rc1813450289@nixpkgs.nixlore.dev>
In-Reply-To: <335455.patch.28b62e18cd63@nixpkgs.nixlore.dev>
References: <335455@nixpkgs.nixlore.dev> <335455.patch.28b62e18cd63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335455#discussion_r1813450289
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rain-bittorrent/package.nix b/pkgs/by-name/ra/rain-bittorrent/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v1.12.17";
> +    sha256 = "sha256-ZO48hY1GnZiSN1LyQ821B1CDmRZJF2AFHBRrHbu07IQ=";
> +  };
> +
> +  vendorHash = "sha256-NS/neEyFKYiK7BvYaDXqzNWkIDBw/p9FiAE3qDge6DU=";
> +
> +  meta = with lib; {
> +    description = "🌧 BitTorrent client and library in Go";

```suggestion
    description = "BitTorrent client and library in Go";
```
