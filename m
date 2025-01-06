From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx
Date: Mon, 06 Jan 2025 04:13:29 +0000
Message-ID: <361006.c2572242177@nixpkgs.nixlore.dev>
In-Reply-To: <361006@nixpkgs.nixlore.dev>
References: <361006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361006#issuecomment-2572242177
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I couldn't make the package build on that machine. But on one of my laptops it builds without problems. As a hotfix, because I couldn't update for a Month now, I just use nix-copy-closure for now.

One thing in which my laptop an my build-server is that the bulid server uses the hardnend profile https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/hardened.nix (but haven't checked if that is the problem solver)
