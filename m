From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add initrd support
Date: Thu, 16 May 2024 14:40:42 +0000
Message-ID: <307528.c2115438079@nixpkgs.nixlore.dev>
In-Reply-To: <307528@nixpkgs.nixlore.dev>
References: <307528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307528#issuecomment-2115438079
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@msanft Now I think the best approach would be to create a new unit from scratch because we'd still need to override the upstream unit even if we renamed it. I'll update the PR later
