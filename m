From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] k3s: use nixosTests.k3s as source reference for tests + minimal refactor
Date: Fri, 12 Jul 2024 18:16:01 +0000
Message-ID: <326575.c2226132749@nixpkgs.nixlore.dev>
In-Reply-To: <326575@nixpkgs.nixlore.dev>
References: <326575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326575#issuecomment-2226132749
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually I see this failure already on the PR to update maintainers to use the team, so maybe it was introduced by #275180 but that didn't trigger passthrough tests?

There was a problem with that PR regarding tests, it did not add `auto-deploy` to K3s package tests, only to NixOS tests. This PR exactly solves that of having to add the reference to two places.
