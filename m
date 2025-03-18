From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets-unstable: 2024-12-02 -> 2025-03-12
Date: Tue, 18 Mar 2025 20:24:48 +0000
Message-ID: <390984.rc2001938722@nixpkgs.nixlore.dev>
In-Reply-To: <390984.rc2001578814@nixpkgs.nixlore.dev>
References: <390984@nixpkgs.nixlore.dev> <390984.rc2001578814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390984#discussion_r2001938722
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -105,13 +94,14 @@ python3Packages.buildPythonApplication {
> [...]
>        mediafile
>        munkres
>        musicbrainzngs
>        platformdirs
>        pyyaml
> -      unidecode
>        typing-extensions
> +      unidecode

I ordered the list alphabetically, `unidecode` was the only item in the list not already in alpha order.
