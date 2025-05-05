From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: fix tests on zfs
Date: Mon, 05 May 2025 17:44:34 +0000
Message-ID: <404279.r2815592645@nixpkgs.nixlore.dev>
In-Reply-To: <404279@nixpkgs.nixlore.dev>
References: <404279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404279#pullrequestreview-2815592645
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We should not be disabling tests when they indicate that something might be legitimately wrong with the built program without understanding what's going on, especially when it's something important for security like this.

The upstream issue for musl was closed btw, so it looks like we should be able to re-enable the tests there too.
