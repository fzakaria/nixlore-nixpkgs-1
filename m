From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draupnir: init at 2.0.0-beta.6
Date: Wed, 18 Sep 2024 22:35:41 +0000
Message-ID: <342893.rc1765830614@nixpkgs.nixlore.dev>
In-Reply-To: <342893.patch.c9192412525c@nixpkgs.nixlore.dev>
References: <342893@nixpkgs.nixlore.dev> <342893.patch.c9192412525c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342893#discussion_r1765830614
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  npmFlags = [ "--legacy-peer-deps" ];
> +  npmRebuildFlags = [ "--build-from-source" ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ sqlite ];
> +
> +  # TODO: move to preNpmRebuild

Unsure yet if I'd like to do this in this PR (would decrease build time by a bit), but we'll see after it gets tested.
