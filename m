From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] esp-idf: init at v5.3
Date: Sun, 03 Nov 2024 19:35:17 +0000
Message-ID: <336992.rc1827051464@nixpkgs.nixlore.dev>
In-Reply-To: <336992.patch.7ab9676bdcf3@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev> <336992.patch.7ab9676bdcf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992#discussion_r1827051464
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esp-idf/package.nix b/pkgs/by-name/es/esp-idf/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    python3Packages.construct
> +    python3Packages.freertos-gdb
> +  ];
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = {
> +    description = "Espressif IoT Development Framework. Official development framework for Espressif SoCs";

```suggestion
    description = "Espressif IoT Development Framework";
```
