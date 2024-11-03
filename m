From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] esp-idf: init at v5.3
Date: Sun, 03 Nov 2024 19:37:01 +0000
Message-ID: <336992.rc1827051673@nixpkgs.nixlore.dev>
In-Reply-To: <336992.patch.92e0fdbb69fe@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev> <336992.patch.92e0fdbb69fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992#discussion_r1827051673
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esp-idf-panic-decoder/default.nix b/pkgs/development/python-modules/esp-idf-panic-decoder/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  propagatedBuildInputs = [ pyelftools ];
> +
> +  pythonImportsCheck = [ "esp_idf_panic_decoder" ];
> +
> +  meta = {
> +    description = "parses ESP-IDF panic handler output (registers & stack dump)";

```suggestion
    description = "Parser for ESP-IDF panic handler output (registers & stack dump)";
```
