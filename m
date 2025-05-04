From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta: wrap maintainers attribute to include team members
Date: Sun, 04 May 2025 17:17:33 +0000
Message-ID: <402991.c2849322744@nixpkgs.nixlore.dev>
In-Reply-To: <402991@nixpkgs.nixlore.dev>
References: <402991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402991#issuecomment-2849322744
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should remove this consumer that was added in #394797: https://github.com/NixOS/nixpkgs/blob/master/ci/eval/compare/maintainers.nix#L58

I think this still applies. At present it'd be concatenating maintainers (which are inclusive of teams) with all the teams. `meta.maintainers or [ ]` is likely sufficient.
