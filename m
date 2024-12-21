From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir_1_18: init at 1.18.0
Date: Sat, 21 Dec 2024 17:12:22 +0000
Message-ID: <366645.r2518691983@nixpkgs.nixlore.dev>
In-Reply-To: <366645@nixpkgs.nixlore.dev>
References: <366645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366645#pullrequestreview-2518691983
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please redo the commits in this PR. The link fix commit currently does not meet the contribution requirements for commit description, and really should be squashed with the upgrade.

I'd also like to see the changing of the default elixir version to be a discrete commit so we can backport elixir 1.18 to 24.11 without changing the default version in that release. If easier you can drop that change entirely here and we'll handle in a separate PR.
