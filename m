From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5: fix mistake
Date: Tue, 14 Nov 2023 20:01:00 +0000
Message-ID: <267503.c1811137765@nixpkgs.nixlore.dev>
In-Reply-To: <267503@nixpkgs.nixlore.dev>
References: <267503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267503#issuecomment-1811137765
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixos-unstable-small is currently broken by this (`plasma5Packages` doesn't contain several required members, like `plasma5`), and the fix works

These changes shouldn't affect non-cross 

`plasma5Packages.plasma5` exists on nixos-unstable-small
