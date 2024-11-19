From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draupnir: init at 2.0.0-beta.6
Date: Tue, 19 Nov 2024 23:29:38 +0000
Message-ID: <342893.rc1849275295@nixpkgs.nixlore.dev>
In-Reply-To: <342893.rc1765829600@nixpkgs.nixlore.dev>
References: <342893@nixpkgs.nixlore.dev> <342893.rc1765829600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342893#discussion_r1849275295
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  npmRebuildFlags = [ "--build-from-source" ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ sqlite ];
> +
> +  # TODO: move to preNpmRebuild
> +  preBuild = ''
> +    rm -r node_modules/better-sqlite3/{build,deps/common.gypi,deps/sqlite3.gyp,deps/sqlite3}

Correct.
