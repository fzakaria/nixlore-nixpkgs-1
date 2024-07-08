From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Mon, 08 Jul 2024 01:38:23 +0000
Message-ID: <272380.rc1667844913@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1667761689@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1667761689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1667844913
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scenic-view/default.nix b/pkgs/development/tools/scenic-view/default.nix
> @@ -81,14 +30,14 @@ in stdenv.mkDerivation rec {
>    inherit pname version src;
>    nativeBuildInputs = [ jdk gradle makeWrapper ];

the simple answer is it isn't, if the intent was to make Gradle use a specific Java, it should be passed as `java.home`.
