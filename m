From: "LucasOe" <LucasOe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Mon, 09 Nov 2026 12:51:51 +0000
Message-ID: <351516.c6740508711@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-6740508711
X-GitHub-Login: LucasOe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In theory, [that is already accounted for](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/programs/steam.nix?rgh-link-date=2026-11-09T03%3A06%3A34.000Z#L85), but doesn't work in practice for whatever reason. Maybe we just need to drop the gamescopeSession.enable requirement?

The code you shared is from nixos-25.05 and has since been removed in https://github.com/NixOS/nixpkgs/pull/524488 because bubblewrap doesn't support `setuid` anymore.
