From: "DeadlySquad13" <DeadlySquad13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Taskopen: 1.1.5 -> 2.0.1
Date: Sat, 10 Aug 2024 10:07:49 +0000
Message-ID: <297473.rc1712617085@nixpkgs.nixlore.dev>
In-Reply-To: <297473.patch.d43432a3a751@nixpkgs.nixlore.dev>
References: <297473@nixpkgs.nixlore.dev> <297473.patch.d43432a3a751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297473#discussion_r1712617085
X-GitHub-Login: DeadlySquad13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/taskopen/default.nix b/pkgs/applications/misc/taskopen/default.nix
> @@ -1,42 +1,49 @@
> [...]
> -
> -stdenv.mkDerivation rec {
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  makeWrapper,
> +  darwin,

Small nitpick: darwin is not used in this file and can be safely removed.
