From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_{qt6Packages,libsForQt5}.*:_don=E2=80=99t_propa?= =?utf-8?q?gate_Darwin_version_inputs?=
Date: Tue, 05 Nov 2024 07:39:12 +0000
Message-ID: <353256.c2456442428@nixpkgs.nixlore.dev>
In-Reply-To: <353256@nixpkgs.nixlore.dev>
References: <353256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353256#issuecomment-2456442428
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully built `qalculate-qt` and `moonlight-qt` on `x86_64-darwin`. There will surely be at least a handful of regressions but the fixes will be trivial and there’s no great way to identify them with certainty.
