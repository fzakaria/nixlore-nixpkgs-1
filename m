From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: substitute --replace with --replace-fail
Date: Sun, 25 Aug 2024 22:05:24 +0000
Message-ID: <337274.c2309011497@nixpkgs.nixlore.dev>
In-Reply-To: <337274@nixpkgs.nixlore.dev>
References: <337274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337274#issuecomment-2309011497
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are CA derivations going to be the default any time soon?

I'm not aware that anyone is actively pushing it forward. Afaik hydra.nixos.org does not support the feature yet (https://github.com/NixOS/hydra/issues/838).

> Maybe these type of changes would be best in a single PR for all packages, to save on CI resources?

Depends on how much overlap there is between the rebuild sets triggered by the changes, you'd have to compare the outputs of the ofborg runs. I don't expect a big win though, and treewide PRs have other disadvantages. Overall I still prefer to do these cleanups together with version bumps.
