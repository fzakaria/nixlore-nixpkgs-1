From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: introduce libgit2_1_8 attribute and init at 1.8.1; cargo-generate: 0.21.1 -> 0.21.3
Date: Mon, 12 Aug 2024 10:43:16 +0000
Message-ID: <333660.rc1713522758@nixpkgs.nixlore.dev>
In-Reply-To: <333660.rc1713317066@nixpkgs.nixlore.dev>
References: <333660@nixpkgs.nixlore.dev> <333660.rc1713317066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333660#discussion_r1713522758
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20372,7 +20372,13 @@ with pkgs;
>  
>    icon-lang = callPackage ../development/interpreters/icon-lang { };
>  
> -  libgit2 = callPackage ../development/libraries/libgit2 {
> +  # Should be flipped for version 1.8.x soon
> +  libgit2 = callPackage ../development/libraries/libgit2/1-7-2.nix {

@SuperSandro2000 Plan is to do exactly that but in next PR that will go to staging. This one is just first step to unblock some merges to master in meantime.
