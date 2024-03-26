From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] power-profiles-daemon: 0.13 -> 0.20
Date: Tue, 26 Mar 2024 08:51:58 +0000
Message-ID: <289748.c2019852084@nixpkgs.nixlore.dev>
In-Reply-To: <289748@nixpkgs.nixlore.dev>
References: <289748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289748#issuecomment-2019852084
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a breaking change, so it's not really supposed to be backported.

The DBus API stayed stable and backward compatible (by exporting the legacy name on top of the new one). I don't think this is a breaking change.

Only the driver names changed to take into account the new multiple driver setup.

I'm unfamiliar with the assumptions made in the KDE/Gnome parsers, though. Maybe they're making extra assumptions wrt. driver name values on top of the DBus API.
