From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] widelands: darwin support
Date: Mon, 19 Aug 2024 18:29:51 +0000
Message-ID: <335858.c2297184438@nixpkgs.nixlore.dev>
In-Reply-To: <335858@nixpkgs.nixlore.dev>
References: <335858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335858#issuecomment-2297184438
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, if you, like me, have Rosetta enabled and don't mind doubling your Nix Store's size, you can test `x86_64-darwin` using `nixpkgs-review --system x86_64-darwin`. I haven't run into any major Rosetta-only issues yet (on Darwin anyway-- Linux Rosetta has some problems)
