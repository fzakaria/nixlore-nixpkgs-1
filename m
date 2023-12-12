From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] haskellPackages.selda: unbreak
Date: Tue, 12 Dec 2023 12:08:32 +0000
Message-ID: <273305.rc1423900614@nixpkgs.nixlore.dev>
In-Reply-To: <273305.rc1423331344@nixpkgs.nixlore.dev>
References: <273305@nixpkgs.nixlore.dev> <273305.rc1423331344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273305#discussion_r1423900614
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -265109,7 +265109,6 @@ self: {
>         description = "Multi-backend, high-level EDSL for interacting with SQL databases";
>         license = lib.licenses.mit;
>         hydraPlatforms = lib.platforms.none;

Ah, I see, I had thought you had just done this by hand!
