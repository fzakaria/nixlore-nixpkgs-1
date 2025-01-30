From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qownnotes: 25.1.5 -> 25.1.6
Date: Thu, 30 Jan 2025 10:45:01 +0000
Message-ID: <377623.c2624134751@nixpkgs.nixlore.dev>
In-Reply-To: <377623@nixpkgs.nixlore.dev>
References: <377623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377623#issuecomment-2624134751
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> qownnotes was updated by R. RyanTM nixpkgs-update bot already previously... I was talking about something that can make use of the new [nix-update-script](https://wiki.nixos.org/wiki/Nixpkgs/Update_Scripts) integration, that was added with this PR.

Yes, the bot will use `passthru.updateScript` (`nix-update-script { }` here) to update the package from now on as we have defined it.
