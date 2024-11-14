From: "ryanccn" <ryanccn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibm-plex: 6.4.0 -> 1.1.0, add @ryanccn as maintainer
Date: Thu, 14 Nov 2024 14:09:56 +0000
Message-ID: <355652.rc1842286278@nixpkgs.nixlore.dev>
In-Reply-To: <355652.rc1842257996@nixpkgs.nixlore.dev>
References: <355652@nixpkgs.nixlore.dev> <355652.rc1842257996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355652#discussion_r1842286278
X-GitHub-Login: ryanccn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ib/ibm-plex/update.sh b/pkgs/by-name/ib/ibm-plex/update.sh
> @@ -0,0 +1,42 @@
> [...]
> +    rm "$dirname/version-new.nix"
> +    exit 0
> +else
> +    echo Updated to version "$version"
> +    mv "$dirname/version-new.nix" "$dirname/version.nix"
> +fi
> +
> +printf '{\n' > "$dirname/hashes.nix"

Personally, I think the current setup is technically simple enough
