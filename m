From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: drop useless pytest-runner
Date: Mon, 23 Sep 2024 11:45:13 +0000
Message-ID: <328922.c2367972638@nixpkgs.nixlore.dev>
In-Reply-To: <328922@nixpkgs.nixlore.dev>
References: <328922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328922#issuecomment-2367972638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can we revert?

We currently don't have a plan to do that, especially because we do not want people to use pytest-runner inside of nixpkgs.

> But if we're going down that route, then do you have a suggestion about how poetry2nix should handle this very large break?

It is not very large when we could remove it from nixpkgs with a 79 line change.

poetry2nix could disable aliases and add a dummy package to void pytest-runner or add it to some ignore list and don't add it to the generated lists.
