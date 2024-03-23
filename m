From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Megasync_and_megacmd_refuse_to_build,_because_package_?= =?utf-8?q?=E2=80=98freeimage-unstable-2021-11-01=E2=80=99_is_marked_as_in?= =?utf-8?q?secure?=
Date: Sat, 23 Mar 2024 09:14:34 +0000
Message-ID: <290949.c2016421594@nixpkgs.nixlore.dev>
In-Reply-To: <290949@nixpkgs.nixlore.dev>
References: <290949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290949#issuecomment-2016421594
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not remove that package from your declarative config and install it imperatively using `nix-env` or `nix profile` with an older nixpkgs pin?

Anyway this is starting to get off-topic. Can you discuss this more in a new issue or the discourse?
