From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipeline: init at 1.15.0
Date: Tue, 30 Jul 2024 11:13:20 +0000
Message-ID: <331039.rc1696781924@nixpkgs.nixlore.dev>
In-Reply-To: <331039.patch.82ab14782892@nixpkgs.nixlore.dev>
References: <331039@nixpkgs.nixlore.dev> <331039.patch.82ab14782892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331039#discussion_r1696781924
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipeline/package.nix b/pkgs/by-name/pi/pipeline/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    gtk4
> +    libadwaita
> +    openssl
> +    pango
> +  ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
> +
> +  postInstall = ''
> +    mkdir -p $out/bin

Why creating a directory here?
