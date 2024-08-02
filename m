From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond: 2.24.3 -> 2.24.4
Date: Fri, 02 Aug 2024 00:11:21 +0000
Message-ID: <329816.r2214272205@nixpkgs.nixlore.dev>
In-Reply-To: <329816@nixpkgs.nixlore.dev>
References: <329816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329816#pullrequestreview-2214272205
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 329816` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- python312Packages.abjad
- python312Packages.abjad.dist

  8 packages built:

- asciidoc-full
- asciidoc-full.dist
- rep (kakounePlugins.rep)
- lenmus
- lilypond
- lilypond-with-fonts
- python311Packages.abjad
- python311Packages.abjad.dist

`asciidoc-full-with-plugins` and `python312Packages.abjad` both fail to build on `master` already. The former is 1 test failure that I have not looked into further (but it is not related to this PR at any rate). I've opened a PR to [fix the latter](https://github.com/NixOS/nixpkgs/pull/331643) though again that is inconsequential to this PR.

Reviewed-by: mattpolzin <mattpolzin@users.noreply.github.com>
