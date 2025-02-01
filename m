From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/labeler.yml: automatically add backport label for PRs touching `ci/`
Date: Sat, 01 Feb 2025 12:10:08 +0000
Message-ID: <374921.c2628927702@nixpkgs.nixlore.dev>
In-Reply-To: <374921@nixpkgs.nixlore.dev>
References: <374921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374921#issuecomment-2628927702
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is now labeling the "backport: release-24.11" label [to every PR](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%22backport%3A+release-24.11%22) now, I guess `"!ci/OWNERS"` is matching all of them now (since it is `any-glob-to-any-file` here).
