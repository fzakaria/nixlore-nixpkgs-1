From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fontbakery: 0.12.9 -> 0.12.10
Date: Fri, 16 Aug 2024 21:30:01 +0000
Message-ID: <334937.r2243579084@nixpkgs.nixlore.dev>
In-Reply-To: <334937@nixpkgs.nixlore.dev>
References: <334937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334937#pullrequestreview-2243579084
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We'll need to fix up passthru.tests since the `check-ufo` subcommand is gone now. Can probably replace it with `check-universal`.
