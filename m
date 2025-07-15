From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: init at 0.5.10
Date: Tue, 15 Jul 2025 20:08:02 +0000
Message-ID: <415884.c3075359190@nixpkgs.nixlore.dev>
In-Reply-To: <415884@nixpkgs.nixlore.dev>
References: <415884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415884#issuecomment-3075359190
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and show a placeholder like "there's nothing here" in the curated section.

From a design perspective it should either be absent/not visible (ideal) or they would be a specific message saying that there is no configuration/curation provided (less ideal).

Re: my comment about branding: I don't have an idea of what Nix branding might look like since NixOS is a general purpose DIY distribution. There could maybe exist a general purpose configuration upstream that can just be used if the distribution doesn't wish to curate anything specific because it looks like the config takes hardcoded flatpak refs instead of being sorted by tags.

I remember seeing mockups for a trending page in the GNOME design matrix but I don't see that there from your screenshot.
