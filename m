From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.servant-JuicyPixels: unbreak
Date: Thu, 09 Nov 2023 13:22:16 +0000
Message-ID: <266449.rc1387994030@nixpkgs.nixlore.dev>
In-Reply-To: <266449.rc1387992597@nixpkgs.nixlore.dev>
References: <266449@nixpkgs.nixlore.dev> <266449.rc1387992597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266449#discussion_r1387994030
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -265763,7 +265763,6 @@ self: {
>         license = lib.licenses.bsd3;
>         hydraPlatforms = lib.platforms.none;

Hmm, I don't appear to be able to auto-commit this through the GitHub UI for some reason...

@sorki Could you commit this change as well?
