From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell package compact is not broken.
Date: Sun, 24 Dec 2023 15:52:58 +0000
Message-ID: <273212.rc1435847873@nixpkgs.nixlore.dev>
In-Reply-To: <273212.rc1421604719@nixpkgs.nixlore.dev>
References: <273212@nixpkgs.nixlore.dev> <273212.rc1421604719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273212#discussion_r1435847873
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -69026,7 +69026,6 @@ self: {
>         description = "Non-GC'd, contiguous storage for immutable data structures";
>         license = lib.licenses.bsd3;
>         hydraPlatforms = lib.platforms.none;
> -       broken = true;

Sorry I missed this, should be all set now.
