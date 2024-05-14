From: "trsteel88" <trsteel88@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] platformsh: 4.17.0 -> 5.0.13
Date: Tue, 14 May 2024 12:03:05 +0000
Message-ID: <309681.rc1599901149@nixpkgs.nixlore.dev>
In-Reply-To: <309681.rc1599453731@nixpkgs.nixlore.dev>
References: <309681@nixpkgs.nixlore.dev> <309681.rc1599453731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309681#discussion_r1599901149
X-GitHub-Login: trsteel88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/platformsh/package.nix b/pkgs/by-name/pl/platformsh/package.nix
> @@ -1,42 +1,34 @@
> [...]
> -      echo "The new version same as the old version."
> -      exit 0
> -    fi
> -
> -    update-source-version "platformsh" "$NEW_VERSION"
> +  version = "5.0.12";
> +
> +  src = {

I'm relatively new to nix and I'm unsure what you need here. Do you have an example or docs I could follow. This was originally a copy of the upsun package which is released under the same repository (different cli though)
