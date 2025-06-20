From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/installation-device:_don=E2=80=99t_includ?= =?utf-8?q?e_`stdenv`?=
Date: Fri, 20 Jun 2025 09:00:44 +0000
Message-ID: <418267.c2990357109@nixpkgs.nixlore.dev>
In-Reply-To: <418267@nixpkgs.nixlore.dev>
References: <418267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418267#issuecomment-2990357109
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s probably the WebKitGTK pulling in GCC thing. That should be fixed and then this should be something like a ~45 MiB uncompressed win I think.
