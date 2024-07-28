From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pygtfs: drop nose dependency
Date: Sun, 28 Jul 2024 10:08:22 +0000
Message-ID: <330504.r2203450638@nixpkgs.nixlore.dev>
In-Reply-To: <330504@nixpkgs.nixlore.dev>
References: <330504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330504#pullrequestreview-2203450638
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please migrate to `pyproject`/`build-system`/`dependencies` and remove the obsolete `disabled`/`postPatch`.
