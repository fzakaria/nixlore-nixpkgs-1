From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher-unwrapped: 1.2.7 -> 1.2.9
Date: Sat, 12 Jul 2025 09:35:54 +0000
Message-ID: <424516.c3064994360@nixpkgs.nixlore.dev>
In-Reply-To: <424516@nixpkgs.nixlore.dev>
References: <424516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424516#issuecomment-3064994360
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> HOTFIX: Revert reaper changes for now, they break umu inside gamescope session in flatpak

Sounds like the fix only applies to flatpak users, so the nix package should be unaffected?
