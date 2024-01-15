From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_vector:_0.34.2_=E2=86=92_0.35.0?=
Date: Mon, 15 Jan 2024 08:53:36 +0000
Message-ID: <280027.c1891608872@nixpkgs.nixlore.dev>
In-Reply-To: <280027@nixpkgs.nixlore.dev>
References: <280027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280027#issuecomment-1891608872
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Master is now using rustc 1.75 which brakes vector build, I've extracted relevant changes from upstream PR https://github.com/vectordotdev/vector/pull/19518, feel free to cherry-pick https://github.com/tvbeat/nixpkgs/commit/a1104bbb559cd72aea3cbc0ec6472605098fd87a
