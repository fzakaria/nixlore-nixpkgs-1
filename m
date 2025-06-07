From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Sat, 07 Jun 2025 12:29:49 +0000
Message-ID: <413892.rc2133796019@nixpkgs.nixlore.dev>
In-Reply-To: <413892.patch.2071cbbe8135@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev> <413892.patch.2071cbbe8135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#discussion_r2133796019
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/nixos-tests-for-files.nix b/maintainers/nixos-tests-for-files.nix

If this is supposed to be used:
- manually as a script, it should probably be in `maintainers/scripts/...`.
- by CI, then it should be somewhere in `ci/`.
- by ofborg only, then it should be in the ofborg repo (?)

I'd say we want this to be used by CI, too. It would be helpful to expose the list of tests which need to be run in the comparison artifact, so that `nixpkgs-review` can pick it up and run those tests?
