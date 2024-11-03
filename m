From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] esp-idf: init at v5.3
Date: Sun, 03 Nov 2024 19:36:25 +0000
Message-ID: <336992.rc1827051583@nixpkgs.nixlore.dev>
In-Reply-To: <336992.patch.f5620ee954d0@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev> <336992.patch.f5620ee954d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992#discussion_r1827051583
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esp-coredump/default.nix b/pkgs/development/python-modules/esp-coredump/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    esptool
> +    pygdbmi
> +  ];
> +
> +  pythonImportsCheck = [ "esp_coredump" ];
> +
> +  meta = {
> +    description = "help users to retrieve and analyse core dumps";

```suggestion
    description = "Retrieve and analyse core dumps from Espressif boards";
```
