From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] esp-idf: init at v5.3
Date: Sun, 03 Nov 2024 19:34:58 +0000
Message-ID: <336992.rc1827051428@nixpkgs.nixlore.dev>
In-Reply-To: <336992.patch.160b9a47b39a@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev> <336992.patch.160b9a47b39a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992#discussion_r1827051428
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esp-idf/esp-clang.nix b/pkgs/by-name/es/esp-idf/esp-clang.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  nativeBuildInputs = lib.optional stdenv.isLinux autoPatchelfHook;
> +  buildInputs = [
> +    libxml2
> +    libz
> +    stdenv.cc.cc.lib
> +  ];
> +}

All of these packages are missing their `meta` attribute.
