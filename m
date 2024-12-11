From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webtunnel: init at 0-unstable-2024-07-06
Date: Wed, 11 Dec 2024 21:36:17 +0000
Message-ID: <364317.rc1881035370@nixpkgs.nixlore.dev>
In-Reply-To: <364317.rc1880767814@nixpkgs.nixlore.dev>
References: <364317@nixpkgs.nixlore.dev> <364317.rc1880767814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364317#discussion_r1881035370
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webtunnel/package.nix b/pkgs/by-name/we/webtunnel/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Pluggable Transport based on HTTP Upgrade(HTTPT)";
> +    homepage = "https://community.torproject.org/relay/setup/webtunnel/";
> +    maintainers = with maintainers; [ gbtb ];
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +  };

It is tracked at #208242.
Reasons are basically performance and correctness (lib.version was sometimes interpolated incorrectly).
