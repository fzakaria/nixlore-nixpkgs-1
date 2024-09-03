From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rustPlatform.fetchCargoTarball: support pname+version
Date: Tue, 03 Sep 2024 20:28:55 +0000
Message-ID: <332975.rc1742648283@nixpkgs.nixlore.dev>
In-Reply-To: <332975.rc1742626930@nixpkgs.nixlore.dev>
References: <332975@nixpkgs.nixlore.dev> <332975.rc1742626930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332975#discussion_r1742648283
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gnome-podcasts/default.nix b/pkgs/applications/audio/gnome-podcasts/default.nix

Also true, if someone's updating one of these packages, they should get a build failure if they don't update the cargo hash (assuming the file changed).
