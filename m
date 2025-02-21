From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmidimon: init at 1.4.1
Date: Fri, 21 Feb 2025 00:38:28 +0000
Message-ID: <383204.rc1964560977@nixpkgs.nixlore.dev>
In-Reply-To: <383204.patch.507dc2767776@nixpkgs.nixlore.dev>
References: <383204@nixpkgs.nixlore.dev> <383204.patch.507dc2767776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383204#discussion_r1964560977
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmidimon/package.nix b/pkgs/by-name/km/kmidimon/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  buildInputs = [
> +    qt6.qtbase
> +    qt6.qttools
> +    qt6.qt5compat
> +    alsa-lib
> +    kdePackages.drumstick
> +  ];
> +

```suggestion
passthru.updateScript = nix-update-script { };
```
