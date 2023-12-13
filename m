From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Test for broken URLs in `manpage-urls.json`
Date: Wed, 13 Dec 2023 19:59:45 +0000
Message-ID: <273773.r1780391749@nixpkgs.nixlore.dev>
In-Reply-To: <273773@nixpkgs.nixlore.dev>
References: <273773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273773#pullrequestreview-1780391749
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about automating this as part of the docs build? It already runs [for every PR that updates the docs](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/manual-nixpkgs.yml), and this check could be done similarly to the [maintainer GitHub id check](https://github.com/NixOS/nixpkgs/blob/master/lib/tests/maintainers.nix). This could be done in `doc/default.nix`.
