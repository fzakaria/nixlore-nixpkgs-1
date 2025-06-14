From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tailscale: run `tailscale up` when in Stopped status, run tailscaled-set after tailscaled-autoconnect
Date: Sat, 14 Jun 2025 16:15:38 +0000
Message-ID: <409924.c2972853462@nixpkgs.nixlore.dev>
In-Reply-To: <409924@nixpkgs.nixlore.dev>
References: <409924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409924#issuecomment-2972853462
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryand56 can you incorporate my suggestion from above (the `systemd.services.tailscaled-set.after` thing) or should we do this in a separate PR?
