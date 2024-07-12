From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] k3s: use nixosTests.k3s as source reference for tests + minimal refactor
Date: Fri, 12 Jul 2024 18:13:25 +0000
Message-ID: <326575.c2226128953@nixpkgs.nixlore.dev>
In-Reply-To: <326575@nixpkgs.nixlore.dev>
References: <326575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326575#issuecomment-2226128953
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually I see this failure already on the PR to update maintainers to use the team, so maybe it was introduced by #275180 but that didn't trigger passthrough tests?

Does it reproduce in your host?

> nix build .#k3s.passthru.tests.single-node .#k3s.passthru.tests.multi-node .#k3s.passthru.tests.etcd .#k3s.passthru.tests.auto-deploy

(Optionally: `--rebuild` flag)
