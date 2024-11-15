From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbvisualizer: init at 24.2.4
Date: Fri, 15 Nov 2024 15:13:38 +0000
Message-ID: <344225.rc1843980134@nixpkgs.nixlore.dev>
In-Reply-To: <344225.patch.2bd8a88ea5b7@nixpkgs.nixlore.dev>
References: <344225@nixpkgs.nixlore.dev> <344225.patch.2bd8a88ea5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344225#discussion_r1843980134
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbvisualizer/package.nix b/pkgs/by-name/db/dbvisualizer/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +      underscoreVersion = lib.concatStringsSep "_" (lib.splitString "." finalAttrs.version);
> +    in
> +    fetchurl {
> +      url = "https://www.dbvis.com/product_download/dbvis-${finalAttrs.version}/media/dbvis_linux_${underscoreVersion}.tar.gz";
> +      hash = "sha256-/K50c7pqpKQ2/EEk2iPSTT+3IbLRF1cdo8GHzkIXiHQ=";
> +    };
> +
> +  nativeBuildInputs = [ makeWrapper ];

miss copyDesktopItem
