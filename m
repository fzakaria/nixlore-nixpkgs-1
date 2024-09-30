From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: add options for defining chains and flowtables
Date: Mon, 30 Sep 2024 11:46:15 +0000
Message-ID: <297871.c2382962124@nixpkgs.nixlore.dev>
In-Reply-To: <297871@nixpkgs.nixlore.dev>
References: <297871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297871#issuecomment-2382962124
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's true, while I don't think it would be a big issue and upstream breaking changes that would break this would break the "raw" way to write nftables rules too, it is still effort to keep it in sync with available expressions.

I think this could be done without the maintenance effort by just having rules be strings or even list of strings (i.e. `rules = ["tcp dport ssh accept"];`) so my initial goal of being able to extend chains is possible and expressions don't need to be nixos types which would remove a huge part of this code.

If someone wants to pick this up and do that, feel free (I might even do that myself in the future) but I currently don't have the energy to do that so for now I'll keep this in [my modules collection](https://git.sr.ht/~dblsaiko/nix-extras/tree/master/item/nixos/ext/networking/nftables).
