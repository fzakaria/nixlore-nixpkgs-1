From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rustPlatform.fetchCargoTarball: support pname+version
Date: Tue, 03 Sep 2024 20:16:13 +0000
Message-ID: <332975.rc1742635096@nixpkgs.nixlore.dev>
In-Reply-To: <332975.rc1742626930@nixpkgs.nixlore.dev>
References: <332975@nixpkgs.nixlore.dev> <332975.rc1742626930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332975#discussion_r1742635096
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gnome-podcasts/default.nix b/pkgs/applications/audio/gnome-podcasts/default.nix

As mentioned in my reply to emily earlier, we need another treewide to fix that. Based on past trainwrecks, it's not a good idea to add a treewide and a substantive change in the same PR, if we can help it - because people rush to merge to avoid merge conflicts for the treewide, at the cost of not reviewing the substantive change properly.
