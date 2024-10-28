From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easyeda2kicad: init at 0.8.0
Date: Mon, 28 Oct 2024 15:37:43 +0000
Message-ID: <349429.rc1819294074@nixpkgs.nixlore.dev>
In-Reply-To: <349429.patch.eee259d67086@nixpkgs.nixlore.dev>
References: <349429@nixpkgs.nixlore.dev> <349429.patch.eee259d67086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349429#discussion_r1819294074
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easyeda2kicad/package.nix b/pkgs/by-name/ea/easyeda2kicad/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    setuptools
> +    pydantic
> +    requests
> +  ];
> +
> +  meta = with lib; {
> +    description = "Convert any LCSC components (including EasyEDA) to KiCad library";
> +    homepage = "https://github.com/uPesy/easyeda2kicad.py";

Please also add `mainProgram` to the meta section
