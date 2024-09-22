From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nix 2.24 upgrade
Date: Sun, 22 Sep 2024 08:11:52 +0000
Message-ID: <343655.c2365961316@nixpkgs.nixlore.dev>
In-Reply-To: <343655@nixpkgs.nixlore.dev>
References: <343655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343655#issuecomment-2365961316
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found some issue with the nix-upgrade test. We need to patch switch-to-configuration to ignore /nix/store transient units.

Also I think this is issue would also happen with the current nix version as systemd creates a nix-store.mount unit that it than tries to unmount.
