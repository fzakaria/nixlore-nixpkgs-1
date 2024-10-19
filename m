From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inkscape: 1.3.2 -> 1.4
Date: Sat, 19 Oct 2024 23:18:52 +0000
Message-ID: <348253.r2379784412@nixpkgs.nixlore.dev>
In-Reply-To: <348253@nixpkgs.nixlore.dev>
References: <348253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348253#pullrequestreview-2379784412
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

lib2geom builds for aarch64-linux and x86_64-darwin fail because of failing tests, seems to be a known upstream issue.
https://gitlab.com/inkscape/lib2geom/-/issues/75
https://gitlab.com/inkscape/lib2geom/-/issues/69

Tests that fail: polynomial-test, line-lest

I suggest disabling these tests on all platforms except x86_64-linux.
