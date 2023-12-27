From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [pre-commit] Forward sys.path to pygrep via PYTHONPATH
Date: Wed, 27 Dec 2023 18:26:16 +0000
Message-ID: <267499.r1797425414@nixpkgs.nixlore.dev>
In-Reply-To: <267499@nixpkgs.nixlore.dev>
References: <267499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267499#pullrequestreview-1797425414
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This PR works on my system, but the commit message doesn’t follow [the commit conventions for package updates](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions). Here’s what I would change:

- Change the subject line to `pre-commit: fix pygrep hooks` so that [it explains why the change is being made](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions).
- Change the body to `Fixes #173707`. It doesn’t sound like proper English without the “es” at the end.

Other than that, this PR looks good.
