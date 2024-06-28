From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] choose-gui: init 1.3.1
Date: Fri, 28 Jun 2024 15:49:20 +0000
Message-ID: <288931.rc1658945791@nixpkgs.nixlore.dev>
In-Reply-To: <288931.rc1658683093@nixpkgs.nixlore.dev>
References: <288931@nixpkgs.nixlore.dev> <288931.rc1658683093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288931#discussion_r1658945791
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/choose-gui/package.nix b/pkgs/by-name/ch/choose-gui/package.nix
> @@ -0,0 +1,48 @@
> +{ lib, stdenv, system, fetchFromGitHub, xcbuild, coreutils, darwin }:

Added to the latest commit! 

Also, GitHub UI/`git` workflow question: do you have suggestions on how to deal with suggested changes? I would love to commit suggestions from GitHub's UI but don't want to add an extra commit that I have to squash later -- so I've just manually added the changes and resolved the reviews. Is there a better way to work with code suggestions that I'm not aware of?
