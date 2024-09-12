From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_topiary:_0.3.0_=E2=86=92_0.4.0?=
Date: Thu, 12 Sep 2024 11:58:44 +0000
Message-ID: <340964.r2300081554@nixpkgs.nixlore.dev>
In-Reply-To: <340964@nixpkgs.nixlore.dev>
References: <340964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340964#pullrequestreview-2300081554
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Since fetching the submodule is doable, avoid replacing the `tree-sitter-bash`'s repository with your own.

This would make checking changes (and verifying that your repo matches upstream's contents) much more difficult, not to mention maintaining that repo creates an additional maintenance burden.
