From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aliza: init at 1.9.7
Date: Sat, 30 Mar 2024 00:49:34 +0000
Message-ID: <285657.rc1544983382@nixpkgs.nixlore.dev>
In-Reply-To: <285657.rc1478610182@nixpkgs.nixlore.dev>
References: <285657@nixpkgs.nixlore.dev> <285657.rc1478610182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285657#discussion_r1544983382
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/medicine/aliza/default.nix b/pkgs/applications/science/medicine/aliza/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    qtbase
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE:STRING=Release"
> +    "-DALIZA_QT_VERSION:STRING=5"
> +    "-DITK_DIR:STRING=${itk}"
> +    "-DMDCM_USE_SYSTEM_ZLIB:BOOL=ON"

... why not?
