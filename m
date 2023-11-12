From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctr: init at 0.7.0. Also dependencies mplcursors and pypdfium2
Date: Sun, 12 Nov 2023 17:05:00 +0000
Message-ID: <265735.rc1390447434@nixpkgs.nixlore.dev>
In-Reply-To: <265735.rc1390301930@nixpkgs.nixlore.dev>
References: <265735@nixpkgs.nixlore.dev> <265735.rc1390301930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265735#discussion_r1390447434
X-GitHub-Login: mara004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/bin.nix b/pkgs/development/python-modules/pypdfium2/bin.nix
> @@ -0,0 +1,152 @@
> [...]
> +      "origin": "pdfium-binaries/nixos",
> +      "flags": []
> +    }
> +    END
> +
> +    cp "${pdfium-bin}/lib/libpdfium.so" src/pypdfium2_raw/libpdfium.so
> +
> +    export PDFIUM_PLATFORM=prepared!${pdfium.platform}:${toString pdfiumVersion_build}

Good to know, thanks.
