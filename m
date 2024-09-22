From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: 0.14.0 -> 0.14.2
Date: Sun, 22 Sep 2024 20:30:35 +0000
Message-ID: <343766.r2320917690@nixpkgs.nixlore.dev>
In-Reply-To: <343766@nixpkgs.nixlore.dev>
References: <343766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343766#pullrequestreview-2320917690
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look fine.  Also ran the tests and the binary locally.

The `ruff` dep (which I think is vendored) takes a weirdly long time to compile, but I guess that's the price of having Python highlighting.

Reviewed-by: scvalex <scvalex@users.noreply.github.com>
