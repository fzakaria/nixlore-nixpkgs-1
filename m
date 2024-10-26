From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packetry: init at 0.4.0
Date: Sat, 26 Oct 2024 13:58:57 +0000
Message-ID: <351392.rc1817856654@nixpkgs.nixlore.dev>
In-Reply-To: <351392.rc1817840120@nixpkgs.nixlore.dev>
References: <351392@nixpkgs.nixlore.dev> <351392.rc1817840120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351392#discussion_r1817856654
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packetry/package.nix b/pkgs/by-name/pa/packetry/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +      gtk4
> +      pango
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.AppKit
> +    ];
> +
> +  # Tests need a display to run

Added :+1:
