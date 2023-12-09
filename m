From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.scat: unbreak
Date: Sat, 09 Dec 2023 23:34:53 +0000
Message-ID: <273211.rc1421609197@nixpkgs.nixlore.dev>
In-Reply-To: <273211.rc1421604114@nixpkgs.nixlore.dev>
References: <273211@nixpkgs.nixlore.dev> <273211.rc1421604114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273211#discussion_r1421609197
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -262949,7 +262949,6 @@ self: {
>         platforms = lib.platforms.x86;
>         hydraPlatforms = lib.platforms.none;
>         mainProgram = "scat";
> -       broken = true;

Ah right, I forgot about this.
