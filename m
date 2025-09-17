From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ant.hook: init, migrate a few packages
Date: Wed, 17 Sep 2025 03:35:30 +0000
Message-ID: <357162.rc2354200801@nixpkgs.nixlore.dev>
In-Reply-To: <357162.patch.a043e4b6e8bc@nixpkgs.nixlore.dev>
References: <357162@nixpkgs.nixlore.dev> <357162.patch.a043e4b6e8bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357162#discussion_r2354200801
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mkgmap/splitter/default.nix b/pkgs/applications/misc/mkgmap/splitter/default.nix
> @@ -62,6 +62,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [
>      jdk
>      ant
> +    ant.hook

Note to self: remove the buildPhase
