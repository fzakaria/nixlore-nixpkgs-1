From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmolcas: fix shebangs in python scripts
Date: Tue, 05 Nov 2024 10:22:04 +0000
Message-ID: <353641.c2456784714@nixpkgs.nixlore.dev>
In-Reply-To: <353641@nixpkgs.nixlore.dev>
References: <353641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353641#issuecomment-2456784714
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pymolcas` broke quietly with the last update or with the latest staging merge (I have not tried to narrow it down). I do not know since when the other python scripts broke.
Something must have changed in how python shebangs are handled. We have not touched the shebang fix in a while.

It might good to add some simple water SCF test as an `installCheckPhase` to capture such failures quicker. I will do that in a separate PR.
