From: "erkingoksuu" <erkingoksuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] update some hashes, and update maintainers list added erkin (me)
Date: Sat, 05 Jul 2025 18:29:28 +0000
Message-ID: <422452.r2990437905@nixpkgs.nixlore.dev>
In-Reply-To: <422452@nixpkgs.nixlore.dev>
References: <422452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422452#pullrequestreview-2990437905
X-GitHub-Login: erkingoksuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Commit messages still need fixed. What's this PR even trying to accomplish? There's no explanation.

Thank you for your review.
I rebased and updated the all commits with squash it.

Explanation:
This pull request adds Amulet Map Editor and all of its required Python dependencies to Nixpkgs.

The initial packaging effort was started with contributions from @Tibso, @pluiedev, and @langsjo. Building on this foundation, I've added the following critical fixes and improvements to ensure the package runs smoothly and stably on NixOS:

    Runtime Crash Fix: The GTK/GSettings error that caused the application to crash when opening the file picker has been resolved by wrapping the package with wrapGAppsHook3. This ensures the application integrates correctly with the desktop environment.

    Dependency Issue Resolution: To fix the build failure caused by a numpy version incompatibility, the package has been pinned to use python312.

    Version Update and Maintenance: The package has been updated to the latest version (0.10.44), dependency hashes have been corrected, and the code style has been standardized using nixpkgs-fmt.

As a result of these changes, amulet-map-editor now works as expected on NixOS.
