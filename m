From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: drop
Date: Sun, 01 Jun 2025 18:22:28 +0000
Message-ID: <412025.c2927652311@nixpkgs.nixlore.dev>
In-Reply-To: <412025@nixpkgs.nixlore.dev>
References: <412025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412025#issuecomment-2927652311
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We require an active committer among the maintainers list for browsers, so no, you cannot just revert this PR per the current set of rules for nixpkgs contributions.

> Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one active committer among the maintainers. This ensures no critical fixes are delayed unnecessarily, endangering unsuspecting users.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package
