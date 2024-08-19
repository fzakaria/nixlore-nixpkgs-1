From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perlless: correct documented warning
Date: Mon, 19 Aug 2024 14:13:12 +0000
Message-ID: <328513.c2296683369@nixpkgs.nixlore.dev>
In-Reply-To: <328513@nixpkgs.nixlore.dev>
References: <328513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328513#issuecomment-2296683369
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would agree but then the option of `system.disableInstallerTools` would no longer be honoured.

What about creating an option for this, say `includeNixosRebuild`. This way it would be possible to flag `disableInstallerTools` as incompatible with `includeNixosRebuild`
