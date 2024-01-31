From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clairvoyant: 3.1.2 -> 3.1.3
Date: Wed, 31 Jan 2024 06:40:43 +0000
Message-ID: <285165.c1918481354@nixpkgs.nixlore.dev>
In-Reply-To: <285165@nixpkgs.nixlore.dev>
References: <285165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285165#issuecomment-1918481354
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to make changes to the nix file, adding `wrapGAppsHook4` to fix the icon not showing in the about window, adding an option to hide the Flatpak banner and switching to the `finalAttrs` pattern. Do I make these changes separately in a new pull request or do I close this one and do the package update in the new pull request as well?
