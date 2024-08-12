From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calamares: 3.3.8, calamares-nixos-extensions: 0.3.18
Date: Mon, 12 Aug 2024 21:57:06 +0000
Message-ID: <331607.c2284972673@nixpkgs.nixlore.dev>
In-Reply-To: <331607@nixpkgs.nixlore.dev>
References: <331607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331607#issuecomment-2284972673
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @DerRockWolf Can I get your review on the calamares bump? I made it into proper `format-patch` style patches, but I didn't remove the `ActiveDirectory` code like yours does in #333877 because it seems inconsequential. I'm pretty sure that's the only difference.

ActiveDirectory is disabled by default, so it shouldn't matter regardless: https://github.com/calamares/calamares/blob/v3.3.8/src/modules/users/users.conf#L272
