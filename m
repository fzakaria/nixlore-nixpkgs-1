From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: Also count added packages as rebuilds
Date: Mon, 02 Dec 2024 20:53:45 +0000
Message-ID: <361206.c2512806688@nixpkgs.nixlore.dev>
In-Reply-To: <361206@nixpkgs.nixlore.dev>
References: <361206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361206#issuecomment-2512806688
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haha I guess so! I feel like `jq` hits a good spot where it's interpreted (so not needing compilation like nixpkgs-vet), not arcane (such as bash), and made for processing (unlike Nix). I'd be happy to merge a rewrite in Nix though, that's definitely more approachable :smile:
