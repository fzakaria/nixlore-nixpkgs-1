From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomnatong: init at 5.07
Date: Sun, 03 Dec 2023 17:19:41 +0000
Message-ID: <269224.rc1413158083@nixpkgs.nixlore.dev>
In-Reply-To: <269224.rc1412766359@nixpkgs.nixlore.dev>
References: <269224@nixpkgs.nixlore.dev> <269224.rc1412766359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269224#discussion_r1413158083
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nomnatong/package.nix b/pkgs/by-name/no/nomnatong/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = {
> +    homepage = "http://nomfoundation.org/nom-tools/Nom-Font";
> +    description = "The Hán-Nôm Coded Character Set and Nom Na Tong Regular Reference Font";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ eclairevoyant ];
> +    platforms = lib.platforms.all;
> +  };

But it's a prebuilt asset, and `binaryNativeCode` is an even worse fit.
