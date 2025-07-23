From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rxvt-unicode: cherry-pick upstream bug fix affecting tmux
Date: Wed, 23 Jul 2025 15:23:19 +0000
Message-ID: <425291.rc2225944068@nixpkgs.nixlore.dev>
In-Reply-To: <425291.rc2207318547@nixpkgs.nixlore.dev>
References: <425291@nixpkgs.nixlore.dev> <425291.rc2207318547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425291#discussion_r2225944068
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
> @@ -113,6 +113,12 @@ stdenv.mkDerivation {
>      )
>      ++ [
>        ./patches/256-color-resources.patch
> +      (fetchPatchFromAUR {

Afaik, exg's mirror is not official, so not really any more authoritative than the aur patch.
