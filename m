From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gd: clean up; lib/licenses: add GD License
Date: Tue, 29 Jul 2025 12:22:51 +0000
Message-ID: <391525.r3067257130@nixpkgs.nixlore.dev>
In-Reply-To: <391525@nixpkgs.nixlore.dev>
References: <391525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391525#pullrequestreview-3067257130
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Build with `fontconfig` irrespective of `withXorg`, as it has no dependency on X,

> Including fontconfig irrespective of the withXorg argument is necessary to build a number of packages generating documentation with Doxygen like wayland in an X‐less environment. If anyone really needs GD without fontconfig, they can still set the argument to null.

Would be nice for the appropriate commit message to contain this rationale.
