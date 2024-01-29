From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pretalx: init 2023.1.3
Date: Mon, 29 Jan 2024 23:07:09 +0000
Message-ID: <280821.r1849883527@nixpkgs.nixlore.dev>
In-Reply-To: <280821@nixpkgs.nixlore.dev>
References: <280821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280821#pullrequestreview-1849883527
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 280821` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  3 packages built:

- pretalx
- pretalx.dist
- pretalx.static

The package definition and build result looks fine, nixos test runs fine, and the manual builds fine and LGTM.

It seems the pytest check `test_change_custom_domain` fails on darwin, and the CI check for by-name will likely trigger on a force push.

Some nits and comments on my end, some of which may not be actionable.
