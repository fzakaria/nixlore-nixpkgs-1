From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hci/nix hotfix
Date: Thu, 07 Mar 2024 14:47:56 +0000
Message-ID: <294055.rc1516278370@nixpkgs.nixlore.dev>
In-Reply-To: <294055.patch.0a87d8dbd999@nixpkgs.nixlore.dev>
References: <294055@nixpkgs.nixlore.dev> <294055.patch.0a87d8dbd999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294055#discussion_r1516278370
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
> @@ -1,3 +1,5 @@
> +{ pkgs, haskellLib }:
> +

Let's keep this around.
