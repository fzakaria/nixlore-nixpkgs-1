From: "OJII3" <OJII3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kdeconnect-macos: init at master-5196-macos
Date: Tue, 15 Jul 2025 07:44:24 +0000
Message-ID: <425048.c3072470873@nixpkgs.nixlore.dev>
In-Reply-To: <425048@nixpkgs.nixlore.dev>
References: <425048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425048#issuecomment-3072470873
X-GitHub-Login: OJII3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried reading this? https://community.kde.org/KDEConnect/Build_MacOS

I tried editing the default.nix at
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/kde/gear/kdeconnect-kde/default.nix
to force a Craft-based build, but Craft fetches its dependencies internally and the SSL verification fails, so it looks like building is impossible.

I'll give up on this for now
