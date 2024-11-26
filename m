From: "zutesuit" <zutesuit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninvaders: init at 0.1.1
Date: Tue, 26 Nov 2024 18:38:07 +0000
Message-ID: <359342.c2501669904@nixpkgs.nixlore.dev>
In-Reply-To: <359342@nixpkgs.nixlore.dev>
References: <359342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359342#issuecomment-2501669904
X-GitHub-Login: zutesuit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated installPhase:
Replaced mkdir and cp commands with the install -Dm755 command for better adherence to Nixpkgs standards.

Included runHook preInstall and runHook postInstall.

Pinned the rev in fetchFromGitHub:
Updated rev to the latest commit hash (c6ab411) for reproducibility.


Restructured to the by-name system:
Moved ninvaders.nix to pkgs/by-name/ni/ninvaders/package.nix as per the new directory structure.

Removed the old pkgs/games/ninvaders directory and associated files.

Updated pkgs/top-level/default.nix, removing the game section.
