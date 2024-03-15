From: "ChanceHarrison" <ChanceHarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hibernation not being automatic using a swap file
Date: Fri, 15 Mar 2024 18:46:08 +0000
Message-ID: <276374.c2000252942@nixpkgs.nixlore.dev>
In-Reply-To: <276374@nixpkgs.nixlore.dev>
References: <276374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276374#issuecomment-2000252942
X-GitHub-Login: ChanceHarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested automatic hibernation using #282022 (specifically by cherry picking the commit in that PR b50070eff9136082f6b3fe86129e930c62d610b6 onto nixos-unstable 9df3e30ce24fd28c7b3e2de0d986769db5d6225d) and hibernation worked for me with using systemd stage 1 (`boot.initrd.systemd.enable = true;`) without setting any resume device or offset or otherwise doing anything.

This is on a Dell XPS 15 9510, in case it becomes relevant.

(Thanks to @ElvishJerricco @ NixCon NA 2024 for the in-person support :pray:)
