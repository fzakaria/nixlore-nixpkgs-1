From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 24.11 -> 25.02
Date: Wed, 02 Apr 2025 16:07:17 +0000
Message-ID: <395515.rc2025165523@nixpkgs.nixlore.dev>
In-Reply-To: <395515.patch.e74daf63f2a7@nixpkgs.nixlore.dev>
References: <395515@nixpkgs.nixlore.dev> <395515.patch.e74daf63f2a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395515#discussion_r2025165523
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -31,20 +31,20 @@
> [...]
>  
>    cargoDeps = rustPlatform.fetchCargoVendor {
>      inherit pname version src;
> -    hash = "sha256-4V75+jS250XfUH6B4VBxtL2t308nyKzhDoq86kq6rp4=";
> +    hash = "sha256-VOonXcW5jbBTZDReMHYZG1efGp5OsHogfO8CitqJRi4=";
>    };
>  
>    yarnOfflineCache = fetchYarnDeps {

yarn's lock file changed, so this hash also needs to update too, right?

.. which is also unfortunately the part of this update that's really hard :/
