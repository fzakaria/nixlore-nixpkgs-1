From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix redirected and broken URLs
Date: Mon, 30 Oct 2023 21:22:01 +0000
Message-ID: <264442.rc1376816954@nixpkgs.nixlore.dev>
In-Reply-To: <264442.patch.e30f48be9482@nixpkgs.nixlore.dev>
References: <264442@nixpkgs.nixlore.dev> <264442.patch.e30f48be9482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264442#discussion_r1376816954
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ctpp2/default.nix b/pkgs/development/libraries/ctpp2/default.nix
> @@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
>    version = "2.8.3";

could be upgraded to v2.9.0 in another PR
