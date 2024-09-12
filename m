From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Thu, 12 Sep 2024 08:34:34 +0000
Message-ID: <341219.rc1756400272@nixpkgs.nixlore.dev>
In-Reply-To: <341219.patch.a3ccb7f562a9@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev> <341219.patch.a3ccb7f562a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#discussion_r1756400272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -21,9 +20,15 @@ let
>      # https://github.com/ValveSoftware/steam-for-linux/issues/5909 is resolved
>      lsb-release
>      # Errors in output without those
> -    pciutils
> +    #pciutils

I think you forgot something from debugging here.
