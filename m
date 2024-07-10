From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Wed, 10 Jul 2024 04:13:28 +0000
Message-ID: <324693.c2219512202@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2219512202
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. According to the documentation, ATA-DMA is still not a default, and iPXE will never use our git pre-fetched source, as this is a necessary upstream deviation. If you'll look at the full diff, you'll see that many patches were removed or rewritten into subsituteInPlace calls.

Arguably the SeaBIOS patch could be rewritten into a substituteInPlace edit as well. Would that be preferable?
