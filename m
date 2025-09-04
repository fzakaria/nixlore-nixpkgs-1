From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palera1n: init at 2.0.2
Date: Thu, 04 Sep 2025 16:32:36 +0000
Message-ID: <394580.rc2322750564@nixpkgs.nixlore.dev>
In-Reply-To: <394580.rc2134988874@nixpkgs.nixlore.dev>
References: <394580@nixpkgs.nixlore.dev> <394580.rc2134988874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394580#discussion_r2322750564
X-GitHub-Login: phodina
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

https://github.com/palera1n/palera1n/issues/655
