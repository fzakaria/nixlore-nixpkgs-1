From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice-365: init at 12.8.2.17001
Date: Thu, 25 Jul 2024 04:22:04 +0000
Message-ID: <329296.rc1690773948@nixpkgs.nixlore.dev>
In-Reply-To: <329296.patch.715e558c85fd@nixpkgs.nixlore.dev>
References: <329296@nixpkgs.nixlore.dev> <329296.patch.715e558c85fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329296#discussion_r1690773948
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpsoffice-365/package.nix b/pkgs/by-name/wp/wpsoffice-365/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +    homepage = "https://365.wps.cn";
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    hydraPlatforms = [ ];
> +    license = licenses.unfreeRedistributable;

make sure wpsoffice-365 is redistributable, otherwise use `licenses.unfree`
