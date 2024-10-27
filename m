From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packetry: init at 0.4.0
Date: Sun, 27 Oct 2024 22:58:09 +0000
Message-ID: <351392.rc1818201552@nixpkgs.nixlore.dev>
In-Reply-To: <351392.rc1818195263@nixpkgs.nixlore.dev>
References: <351392@nixpkgs.nixlore.dev> <351392.rc1818195263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351392#discussion_r1818201552
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packetry/package.nix b/pkgs/by-name/pa/packetry/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +      pango
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk_11_0.frameworks.AppKit
> +    ];
> +
> +  # Tests need a display to run
> +  doCheck = false;

Thanks for digging into this. I'm guessing the `versionCheckHook` is still good to keep around?
