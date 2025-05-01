From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta: wrap maintainers attribute to include team members
Date: Thu, 01 May 2025 22:13:57 +0000
Message-ID: <402991.c2845895157@nixpkgs.nixlore.dev>
In-Reply-To: <402991@nixpkgs.nixlore.dev>
References: <402991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402991#issuecomment-2845895157
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should remove this consumer that was added in #394797: https://github.com/NixOS/nixpkgs/blob/master/ci/eval/compare/maintainers.nix#L58

Apart from that, we can close the Repology and s.n.o. PRs, since the behavior is now compatible with both of them.
