From: "ludat" <ludat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsv: 0.138.0 -> 2.2.1
Date: Sun, 16 Feb 2025 02:54:44 +0000
Message-ID: <382472.c2661208038@nixpkgs.nixlore.dev>
In-Reply-To: <382472@nixpkgs.nixlore.dev>
References: <382472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382472#issuecomment-2661208038
X-GitHub-Login: ludat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like https://github.com/dathere/qsv/releases/tag/3.0.0 is the latest? Can we update to that here as well?

not quite yet, that needs rustc `1.84.1` and we are still using `1.84.0`, and I don't want to delay this further so when rustc gets updated I can create a new PR
