From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flashlabel-yxwl: init at 1.2.1
Date: Wed, 30 Apr 2025 15:50:21 +0000
Message-ID: <350375.rc2068971043@nixpkgs.nixlore.dev>
In-Reply-To: <350375.patch.899c84efdbe5@nixpkgs.nixlore.dev>
References: <350375@nixpkgs.nixlore.dev> <350375.patch.899c84efdbe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350375#discussion_r2068971043
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashlabel-yxwl/package.nix b/pkgs/by-name/fl/flashlabel-yxwl/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +        - Y8 Pro
> +        - Y80
> +    '';
> +    homepage = "https://help.flashlabel.com/support/solutions/articles/150000191214";
> +    downloadPage = "https://flashlabel.net/YXWL-A4driver-linux";
> +    license = lib.licenses.unfree;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    platforms = [ "x86_64-linux" ];

you can leave an empty maintainers block here if you don't want to maintain it. but the expectation is that you should add yourself to maintainers if you init a package.
