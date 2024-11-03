From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] esp-idf: init at v5.3
Date: Sun, 03 Nov 2024 19:36:44 +0000
Message-ID: <336992.rc1827051637@nixpkgs.nixlore.dev>
In-Reply-To: <336992.patch.ecb66fe745ff@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev> <336992.patch.ecb66fe745ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992#discussion_r1827051637
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esp-idf-monitor/default.nix b/pkgs/development/python-modules/esp-idf-monitor/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    esp-idf-panic-decoder
> +    pyserial
> +  ];
> +
> +  pythonImportsCheck = [ "esp_idf_monitor" ];
> +
> +  meta = {
> +    description = "serial communication input and output in ESP-IDF projects";

```suggestion
    description = "Serial communication input and output in ESP-IDF projects";
```
