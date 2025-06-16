From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tree-sitter: 0.25.4 -> 0.25.6, update grammars
Date: Mon, 16 Jun 2025 18:05:50 +0000
Message-ID: <414233.c2977549314@nixpkgs.nixlore.dev>
In-Reply-To: <414233@nixpkgs.nixlore.dev>
References: <414233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414233#issuecomment-2977549314
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> guess because the rebuild count comes from the vim plugins which isn't deemed as heavy for hydra?

IIRC vim plugins aren't built by hydra, and they're unlikely to be transitive dependencies of anything that is. So as far as hydra is concerned, a vim plugins update is close to zero rebuilds.
