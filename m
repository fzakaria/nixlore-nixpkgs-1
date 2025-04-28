From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensuperclone: init at 2.4.1
Date: Mon, 28 Apr 2025 05:41:39 +0000
Message-ID: <279900.rc2062920948@nixpkgs.nixlore.dev>
In-Reply-To: <279900.rc1832183162@nixpkgs.nixlore.dev>
References: <279900@nixpkgs.nixlore.dev> <279900.rc1832183162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279900#discussion_r2062920948
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensuperclone/package.nix b/pkgs/by-name/op/opensuperclone/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    gtk3
> +    libconfig
> +    libusb1
> +    libusb-compat-0_1
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "GIT_REVISION" "nixpkgs")

ping @TomaSajt
