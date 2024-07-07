From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 07 Jul 2024 21:18:56 +0000
Message-ID: <272380.rc1667766723@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1667761689@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1667761689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1667766723
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scenic-view/default.nix b/pkgs/development/tools/scenic-view/default.nix
> @@ -81,14 +30,14 @@ in stdenv.mkDerivation rec {
>    inherit pname version src;
>    nativeBuildInputs = [ jdk gradle makeWrapper ];

I simply ported the previous derivation, I'll check if this works without jdk input later
