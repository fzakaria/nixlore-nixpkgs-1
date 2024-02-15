From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware-image: ERROR: cptofs failed. diskSize might be too small for closure
Date: Thu, 15 Feb 2024 20:48:55 +0000
Message-ID: <263676.c1947317730@nixpkgs.nixlore.dev>
In-Reply-To: <263676@nixpkgs.nixlore.dev>
References: <263676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263676#issuecomment-1947317730
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you have /tmp on a tmpfs? if yes that is probably running full? or maybe the VM is running out of memory

No, it's not. But in the linked issue some think it may be resolved by https://github.com/nix-community/nixos-generators/pull/292
