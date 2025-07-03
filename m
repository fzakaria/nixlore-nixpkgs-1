From: "joshprk" <joshprk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oink: add `environmentFile` option
Date: Thu, 03 Jul 2025 01:34:33 +0000
Message-ID: <415394.c3030061196@nixpkgs.nixlore.dev>
In-Reply-To: <415394@nixpkgs.nixlore.dev>
References: <415394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415394#issuecomment-3030061196
X-GitHub-Login: joshprk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made this PR because, from my knowledge, specifying the secret in the current way (as a string in the Nix config) will expose it to the public world-readable store, and most secrets management solutions like sops-nix focus on solving this by creating files outside of the nix store on system boot from encrypted files in the store or otherwise. Please let me know if I might be mistaken.

Also, is there anyone with write access that might be able to merge this PR? I have no idea who to ping, so sorry if I'm pinging the wrong person :p @bjornfor
