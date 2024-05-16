From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] platformsh: 4.17.0 -> 5.0.13
Date: Thu, 16 May 2024 09:56:16 +0000
Message-ID: <309681.rc1603028294@nixpkgs.nixlore.dev>
In-Reply-To: <309681.rc1599453731@nixpkgs.nixlore.dev>
References: <309681@nixpkgs.nixlore.dev> <309681.rc1599453731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309681#discussion_r1603028294
X-GitHub-Login: spk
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

File has been updated to latest version with darwin too in https://github.com/nixos/nixpkgs/blob/51f5b20cdba6d80024fa5c76147146442eb8137c/pkgs/by-name/up/upsun/package.nix
