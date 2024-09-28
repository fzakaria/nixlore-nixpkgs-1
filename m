From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: fix seabios path
Date: Sat, 28 Sep 2024 20:04:36 +0000
Message-ID: <345172.c2380881575@nixpkgs.nixlore.dev>
In-Reply-To: <345172@nixpkgs.nixlore.dev>
References: <345172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345172#issuecomment-2380881575
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we'd have something similar to `OVMF.firmware`. @AndersonTorres as the SeaBIOS maintainer, would you be opposed to a `passthru.firmware` attribute that pointed to `${finalAttrs.finalPackage}/share/seabios/${firmware}` where `firmware` is `Csm16.bin` by default?
