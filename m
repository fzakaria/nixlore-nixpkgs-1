From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: go via the Nix daemon even as `root`
Date: Wed, 11 Jun 2025 15:52:18 +0000
Message-ID: <415701.c2963353978@nixpkgs.nixlore.dev>
In-Reply-To: <415701@nixpkgs.nixlore.dev>
References: <415701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415701#issuecomment-2963353978
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't it make more sense to change Lix's default behaviour (in absence of the `NIX_REMOTE` variable) rather than adding yet another environment variable for everyone all the time?

This would break non-NixOS users, no?
