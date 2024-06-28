From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] choose-gui: init 1.3.1
Date: Fri, 28 Jun 2024 15:54:32 +0000
Message-ID: <288931.rc1658951124@nixpkgs.nixlore.dev>
In-Reply-To: <288931.rc1658949011@nixpkgs.nixlore.dev>
References: <288931@nixpkgs.nixlore.dev> <288931.rc1658949011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288931#discussion_r1658951124
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/choose-gui/package.nix b/pkgs/by-name/ch/choose-gui/package.nix
> @@ -0,0 +1,48 @@
> +{ lib, stdenv, system, fetchFromGitHub, xcbuild, coreutils, darwin }:

Sorry, I forgot to push from my local machine -- latest commit fixes this :smile:
