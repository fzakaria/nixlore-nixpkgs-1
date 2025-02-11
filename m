From: "asappia" <asappia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vwifi: init at 6.3-unstable-2025-02-04
Date: Tue, 11 Feb 2025 05:51:14 +0000
Message-ID: <375260.rc1950265627@nixpkgs.nixlore.dev>
In-Reply-To: <375260.rc1950263138@nixpkgs.nixlore.dev>
References: <375260@nixpkgs.nixlore.dev> <375260.rc1950263138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375260#discussion_r1950265627
X-GitHub-Login: asappia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vw/vwifi/package.nix b/pkgs/by-name/vw/vwifi/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''
> +    checksRan=0
> +    for bin in $out/bin/vwifi-*; do
> +      echo -n "$(basename -- "$bin"): "
> +      $bin --version 2>&1 | grep -F "$version"

Done. Thanks
