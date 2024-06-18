From: "netthier" <netthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kluctl: 2.22.1 -> 2.25.0
Date: Tue, 18 Jun 2024 10:14:38 +0000
Message-ID: <280260.c2175731829@nixpkgs.nixlore.dev>
In-Reply-To: <280260@nixpkgs.nixlore.dev>
References: <280260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280260#issuecomment-2175731829
X-GitHub-Login: netthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kluctl/kluctl/pull/1099 was just merged, meaning I can remove the go-embed-python hack and simplify the build again. I've tested it with kluctl master and it seems to work perfectly.
Once a stable version containing that PR gets released I'll update the commit accordingly and finally move this PR out of draft.
