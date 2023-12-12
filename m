From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zef: 0.21.0 -> 0.21.1
Date: Tue, 12 Dec 2023 09:03:39 +0000
Message-ID: <273322.c1851574275@nixpkgs.nixlore.dev>
In-Reply-To: <273322@nixpkgs.nixlore.dev>
References: <273322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273322#issuecomment-1851574275
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @drupol, notice that this PR also includes an additional ~~unrelated~~ commit with changes not described in the title or PR description https://github.com/NixOS/nixpkgs/pull/273322/commits/507902558c92350919981c1a33d1928dd11446bc

Although this is unlikely to break `zef` or cause any downstream issues, I think it would be nice with some additional context (i.e. is the `finalAttrs` pattern related to the `makeBinaryWrapper` change?) before it is self merged.
