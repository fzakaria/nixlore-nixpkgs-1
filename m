From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transifex-client: remove as deprecated
Date: Wed, 10 Jan 2024 20:17:54 +0000
Message-ID: <277409.rc1447923140@nixpkgs.nixlore.dev>
In-Reply-To: <277409.rc1442821275@nixpkgs.nixlore.dev>
References: <277409@nixpkgs.nixlore.dev> <277409.rc1442821275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277409#discussion_r1447923140
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -954,6 +954,7 @@ mapAliases ({
>    tokodon = plasma5Packages.tokodon;
>    tor-browser-bundle-bin = tor-browser; # Added 2023-09-23
>    transfig = fig2dev; # Added 2022-02-15
> +  transifex-client = transifex-cli; # Added 2023-12-29

Actually it's drop-in replacement.
