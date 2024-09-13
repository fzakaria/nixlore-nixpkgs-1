From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_topiary:_0.3.0_=E2=86=92_0.4.0?=
Date: Fri, 13 Sep 2024 06:43:27 +0000
Message-ID: <340964.c2348152769@nixpkgs.nixlore.dev>
In-Reply-To: <340964@nixpkgs.nixlore.dev>
References: <340964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340964#issuecomment-2348152769
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The interesting bit here is that upstream tree-sitter-bash *has* removed the submodule dependency altogether so it can be safely skipped/ignored for this specific package upgrade, but topiary won’t be the last package needing a submodule like this. The obvious solution is to replace submodules & language package managers with Nix but I am not yet the Dictator of Software.
