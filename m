From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ja2-stracciatella: refactor
Date: Tue, 28 Jan 2025 10:48:18 +0000
Message-ID: <353027.rc1931943048@nixpkgs.nixlore.dev>
In-Reply-To: <353027.patch.48de9002941f@nixpkgs.nixlore.dev>
References: <353027@nixpkgs.nixlore.dev> <353027.patch.48de9002941f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353027#discussion_r1931943048
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/ja2-stracciatella/package.nix b/pkgs/by-name/ja/ja2-stracciatella/package.nix
> @@ -46,17 +44,12 @@ stdenv.mkDerivation {
> [...]
> -      Cocoa
> -    ];
> +  buildInputs = [
> +    SDL2
> +    fltk
> +    rapidjson
> +    gtest
> +  ];

These formatting changes look like they shouldn't be part of the commit that moves the package to by-name?
