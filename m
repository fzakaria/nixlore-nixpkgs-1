From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/installation-device:_don=E2=80=99t_includ?= =?utf-8?q?e_`stdenv`?=
Date: Sat, 21 Jun 2025 19:22:22 +0000
Message-ID: <418267.c2993733142@nixpkgs.nixlore.dev>
In-Reply-To: <418267@nixpkgs.nixlore.dev>
References: <418267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418267#issuecomment-2993733142
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/418819 should make this a bigger win. Apparently it’s some ~80 MiB compressed  savings to drop `stdenv` from the minimal ISO even without it. `stdenv` is currently required for NixOS installations, though (but it’s easy to move those cases to `stdenvNoCC` and offline installs aren’t currently possible yet anyway, so I don’t think it needs to block this).
