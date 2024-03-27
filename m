From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nsd: add multi-master-check and zonefiles-write options
Date: Wed, 27 Mar 2024 18:46:38 +0000
Message-ID: <290510.c2023703912@nixpkgs.nixlore.dev>
In-Reply-To: <290510@nixpkgs.nixlore.dev>
References: <290510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290510#issuecomment-2023703912
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NSD 4.8.0 removed the database option: https://github.com/NLnetLabs/nsd/releases/tag/NSD_4_8_0_REL
Not sure why it's still in their documentation, but it doesn't serve any purpose anymore. I hadn't seen the database nixos option originally, but I might as well update this PR to remove it.
I also assumed that ofBorg would ping maintainers, but it seems it didn't pick you up: https://gist.github.com/GrahamcOfBorg/9ed65edb3d030d04f2498cf8238dc64b
Looks like I'll have to double check next time.
