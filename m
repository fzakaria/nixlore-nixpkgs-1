From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: drop scripted initrd networking
Date: Fri, 12 Jul 2024 22:56:08 +0000
Message-ID: <287043.c2226482920@nixpkgs.nixlore.dev>
In-Reply-To: <287043@nixpkgs.nixlore.dev>
References: <287043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287043#issuecomment-2226482920
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should work:

It doesn't, see https://github.com/NixOS/nixpkgs/blob/591db34a9b4d569b003aed5936b55b04d3b947ee/nixos/modules/system/boot/networkd.nix#L2893

~~Would it make sense to make this conditional upon `!flushBeforeStage2`?~~

discussion moved to Matrix/NixOS systemd. After this, I will have another blocker - multi-device bcachefs + LUKS, so if this PR is merged, I'll have to use scripted networking out of tree until bcachefs issues are resolved
