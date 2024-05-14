From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tartan: 0.3.0-unstable-2021-12-13 -> 0.3.0-unstable-2023-10-11
Date: Tue, 14 May 2024 10:05:31 +0000
Message-ID: <311443.rc1599751902@nixpkgs.nixlore.dev>
In-Reply-To: <311443.patch.6dd36412f26c@nixpkgs.nixlore.dev>
References: <311443@nixpkgs.nixlore.dev> <311443.patch.6dd36412f26c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311443#discussion_r1599751902
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tartan/package.nix b/pkgs/by-name/ta/tartan/package.nix
> @@ -45,7 +46,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      broken = stdenv.isDarwin;
>      description = "Tools and Clang plugins for developing code with GLib";
> -    homepage = "https://freedesktop.org/wiki/Software/tartan";
> +    homepage = "https://gitlab.freedesktop.org/tartan/tartan/-/wikis/home";

We [abandoned the wiki in favour of just using README](https://gitlab.freedesktop.org/tartan/tartan/-/commit/228c2a7c1a43faad4837bbb1d9d21dd6e7ac597b) so this should just point to https://gitlab.freedesktop.org/tartan/tartan.

I thought we already disabled the wiki but apparently I just did not notice it in the GitLab menu.
