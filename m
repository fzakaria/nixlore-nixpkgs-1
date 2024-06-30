From: "gianmarcogg03" <gianmarcogg03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud upgrade from 28 to 29 fails because of the Files app
Date: Sun, 30 Jun 2024 11:09:14 +0000
Message-ID: <322621.c2198524458@nixpkgs.nixlore.dev>
In-Reply-To: <322621@nixpkgs.nixlore.dev>
References: <322621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322621#issuecomment-2198524458
X-GitHub-Login: gianmarcogg03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The app paths are `/nix/store/yw3sh97ajpnnw1nxmdc8hzba8xw5afhr-nextcloud-28.0.5-with-apps/apps` and `/nix/store/yw3sh97ajpnnw1nxmdc8hzba8xw5afhr-nextcloud-28.0.5-with-apps/store-apps`. The files app directory is present only in the first app path, although both have other app directories for extensions to the files app (such as files_external, files_fulltextsearch, files_rightclick, etc.) if that has any impact on this problem.
