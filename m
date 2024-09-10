From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/virtualisation: add shared options, merge various diskSize options
Date: Tue, 10 Sep 2024 21:51:47 +0000
Message-ID: <341058.c2342071539@nixpkgs.nixlore.dev>
In-Reply-To: <341058@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058#issuecomment-2342071539
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm.. the installer tests failing according to ofborg seem to run fine locally and as it's a timeout, maybe hydra is overburdened or so? :thinking: 

`nom-build -A nixosTests.installer.bcachefsSimple -A nixosTests.installer.clevisBcachefs -A nixosTests` needs almost 8 minutes on a rather beefy server, doing nothing else. But it finishes successfully.
