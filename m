From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: 1.3.0 -> 1.3.2
Date: Thu, 11 Jul 2024 16:17:27 +0000
Message-ID: <326341.c2223350432@nixpkgs.nixlore.dev>
In-Reply-To: <326341@nixpkgs.nixlore.dev>
References: <326341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326341#issuecomment-2223350432
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whenever adding the release/changelog information, add it to the body of git commit message. GitHub will automatically add it to the PR.

Such as:
> Release: https://github.com/gleam-lang/gleam/releases/tag/v1.3.2
> Changelog: https://github.com/gleam-lang/gleam/blob/v1.3.2/CHANGELOG.md
> Diff: https://github.com/gleam-lang/gleam/compare/v1.3.0...v1.3.2

No need to mention details, since that can be looked up at URL.
