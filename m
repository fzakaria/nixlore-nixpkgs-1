From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: 9.1.1 -> 9.3.0
Date: Wed, 12 Jun 2024 17:47:19 +0000
Message-ID: <319042.r2113702843@nixpkgs.nixlore.dev>
In-Reply-To: <319042@nixpkgs.nixlore.dev>
References: <319042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319042#pullrequestreview-2113702843
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM, maybe this is a good opportunity to run a `nix build --rebuild` on all derivations that have a `pnpmDeps` attribute?

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>
