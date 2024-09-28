From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: fix seabios path
Date: Sat, 28 Sep 2024 20:09:17 +0000
Message-ID: <345172.c2380882708@nixpkgs.nixlore.dev>
In-Reply-To: <345172@nixpkgs.nixlore.dev>
References: <345172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345172#issuecomment-2380882708
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I'm assuming #341429 will need to override `seabios` to point to `qubes-seabios`? (which will have the same `passthru.firmware` but that points to the Qubes-specific executable.)
