From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_{qt6Packages,libsForQt5}.*:_don=E2=80=99t_propa?= =?utf-8?q?gate_Darwin_version_inputs?=
Date: Sun, 03 Nov 2024 01:32:12 +0000
Message-ID: <353256.c2453253373@nixpkgs.nixlore.dev>
In-Reply-To: <353256@nixpkgs.nixlore.dev>
References: <353256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353256#issuecomment-2453253373
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed an eval fix.

@paparodeo reminded me that this should actually be okay freeze‐wise because the major desktop environments are handled specially in the policy, which, sure, I’ll take it.
