From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] esp-idf: init at v5.3
Date: Sun, 03 Nov 2024 19:37:29 +0000
Message-ID: <336992.rc1827051718@nixpkgs.nixlore.dev>
In-Reply-To: <336992.patch.fba5b5486cdd@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev> <336992.patch.fba5b5486cdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992#discussion_r1827051718
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esp-idf-size/default.nix b/pkgs/development/python-modules/esp-idf-size/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    pyyaml
> +    rich
> +  ];
> +
> +  pythonImportsCheck = [ "esp_idf_size" ];
> +
> +  meta = {
> +    description = "explore statically allocated RAM used by the final binary firmware image";

```suggestion
    description = "Explore statically allocated RAM used in final Espressif firmware image";
```
