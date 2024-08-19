From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add applyPatches and support patch directories
Date: Mon, 19 Aug 2024 15:15:18 +0000
Message-ID: <335579.rc1721957739@nixpkgs.nixlore.dev>
In-Reply-To: <335579.patch.4fbdb505d76f@nixpkgs.nixlore.dev>
References: <335579@nixpkgs.nixlore.dev> <335579.patch.4fbdb505d76f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335579#discussion_r1721957739
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -837,24 +837,8 @@ rec {
> [...]
> -          sha256 = "1nlzx171y3r3jbk0qhvnl711kmdk57jlq4na8f8bs8wz2pbffymr";
> -        })
> -      ];
> -    }
> -
> -   */
> +  # Docs in doc/build-helpers/trivial-build-helpers.chapter.md
> +  # See https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-applyPatches

Awesome, thank you.
