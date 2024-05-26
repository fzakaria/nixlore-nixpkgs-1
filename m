From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] motif: fix build with clang
Date: Sun, 26 May 2024 09:31:00 +0000
Message-ID: <302635.rc1615142061@nixpkgs.nixlore.dev>
In-Reply-To: <302635.rc1615141585@nixpkgs.nixlore.dev>
References: <302635@nixpkgs.nixlore.dev> <302635.rc1615141585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302635#discussion_r1615142061
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/motif/default.nix b/pkgs/development/libraries/motif/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>    propagatedBuildInputs = [ libXp libXau ];
>  
>    prePatch = lib.optionalString (!demoSupport) ''

I suppose so!
