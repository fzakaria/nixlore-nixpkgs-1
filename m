From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quran-companion: init at 1.3.2
Date: Tue, 28 Jan 2025 20:54:03 +0000
Message-ID: <369912.rc1932845013@nixpkgs.nixlore.dev>
In-Reply-To: <369912@nixpkgs.nixlore.dev>
References: <369912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369912#discussion_r1932845013
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quran-companion/package.nix b/pkgs/by-name/qu/quran-companion/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    qt6.wrapQtAppsHook
> +    cmake
> +  ];
> +
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
> +
> +  meta = {
> +    description = "Free and open-source desktop Quran reader and player 💻";

```suggestion
    description = "Free and open-source desktop Quran reader and player";
```
