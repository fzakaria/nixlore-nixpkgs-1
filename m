From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nextcloud18.packages.apps.{files_markdown,files_texteditor,memories,news}
Date: Wed, 24 Jan 2024 16:59:40 +0000
Message-ID: <280709.c1908551055@nixpkgs.nixlore.dev>
In-Reply-To: <280709@nixpkgs.nixlore.dev>
References: <280709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280709#issuecomment-1908551055
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As stated [here](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/servers/nextcloud/packages/README.md)

all packages listed in `nextcloud-apps.json` will be defined/packaged if the latest version is available to corresponding Nextcloud versions when `./generate.sh` is executed.

As of today, all four apps(files_markdown,files_texteditor,memories,news) is defined in `nextcloud-apps.json` but files_markdown and files_texteditor is not available to Nextcloud 28.


Related upstream issue:
icewind1991/files_markdown#218
nextcloud/files_texteditor#816
