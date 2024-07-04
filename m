From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haskellPackages: adjust to new releases
Date: Thu, 04 Jul 2024 12:45:54 +0000
Message-ID: <323018.rc1665662640@nixpkgs.nixlore.dev>
In-Reply-To: <323018.patch.99f8dac5c82f@nixpkgs.nixlore.dev>
References: <323018@nixpkgs.nixlore.dev> <323018.patch.99f8dac5c82f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323018#discussion_r1665662640
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2109,10 +2100,7 @@ self: super: {
>    ] (doJailbreak super.cli-nix);
>  
>    # https://github.com/obsidiansystems/nix-thunk/pull/51/

Same here
