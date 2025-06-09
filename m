From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palera1n: init at 2.0.2
Date: Mon, 09 Jun 2025 03:51:42 +0000
Message-ID: <394580.rc2134988874@nixpkgs.nixlore.dev>
In-Reply-To: <394580.patch.b74b9b136335@nixpkgs.nixlore.dev>
References: <394580@nixpkgs.nixlore.dev> <394580.patch.b74b9b136335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394580#discussion_r2134988874
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/palera1n/package.nix b/pkgs/by-name/pa/palera1n/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +  ramdisk-dmg = fetchurl {
> +    url = "https://cdn.nickchan.lol/palera1n/c-rewrite/deps/ramdisk.dmg";
> +    hash = "sha256-OekH2XOrdySJLcejyUkB7k9z34PMrHw0Ir8+TR7dTTg=";
> +  };
> +
> +  binpack-dmg = fetchurl {
> +    url = "https://cdn.nickchan.lol/palera1n/c-rewrite/deps/binpack.dmg";
> +    hash = "sha256-lmcjseDY3zL0qGdMP5FriDKVK/ctP2ePvAOQsNIb9T4=";

these two have different hashes already it seems
