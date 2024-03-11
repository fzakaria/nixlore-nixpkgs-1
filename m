From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add styleguide on use of `with` to CONTRIBUTING.md
Date: Mon, 11 Mar 2024 07:38:30 +0000
Message-ID: <294383.r1927088203@nixpkgs.nixlore.dev>
In-Reply-To: <294383@nixpkgs.nixlore.dev>
References: <294383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294383#pullrequestreview-1927088203
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think as-is, this is too narrow of a scope (focusing on `meta` only). Perhaps this should be phrased to discourage `with` in _any_ scope where its use may cause confusion. Clarifying the use in `meta` within a couple of bullets is fine to me, as long as we also explain (and focus on) the general policy.
