From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 10:40:52 +0000
Message-ID: <350736.rc1814734031@nixpkgs.nixlore.dev>
In-Reply-To: <350736.patch.cdddf15c8166@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev> <350736.patch.cdddf15c8166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#discussion_r1814734031
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixpkgs-openjdk-updater/package.nix b/pkgs/by-name/ni/nixpkgs-openjdk-updater/package.nix

Small nit, but maybe we should call this `_nixpkgs-openjdk-updater` since this is not supposed to be exported in all-packages and I don't want to go through the aliases shenanigans if we ever want to remove this script.

But not strong opinions here, if you think this is fine @emilazy it is to me.
