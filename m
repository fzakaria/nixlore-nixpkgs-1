From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ja2-stracciatella: refactor
Date: Tue, 28 Jan 2025 10:57:24 +0000
Message-ID: <353027.rc1931956898@nixpkgs.nixlore.dev>
In-Reply-To: <353027.rc1931943048@nixpkgs.nixlore.dev>
References: <353027@nixpkgs.nixlore.dev> <353027.rc1931943048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353027#discussion_r1931956898
X-GitHub-Login: TomaSajt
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

Removing the darwin cruft, should go together with the move, IMO, since it should be a NOOP.
And I wanted every commit to be correctly formatted.

I can change this if you want, but I'd rather not waste time on it.
