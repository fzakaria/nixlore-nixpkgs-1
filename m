From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update hyprland workspaces
Date: Sun, 08 Dec 2024 23:04:25 +0000
Message-ID: <363391.rc1875073924@nixpkgs.nixlore.dev>
In-Reply-To: <363391.patch.9543e266b1d9@nixpkgs.nixlore.dev>
References: <363391@nixpkgs.nixlore.dev> <363391.patch.9543e266b1d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363391#discussion_r1875073924
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

Please *do not* format the `maintainers-list.nix` file. A treewide PR will soon do it for you, and formatting such a massive file without prior coordination may cause multiple unintended merge conflicts in the other branches of Nixpkgs.
