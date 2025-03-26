From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Wed, 26 Mar 2025 22:06:04 +0000
Message-ID: <393359.c2755847681@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2755847681
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin doesn’t have any blockers (AFAIK). The SDK and toolchain situation is pretty good right now.

I would like to move the old frameworks to `darwin-aliases.nix` once the tree-wide reformat is done, but the timeline for breaking changes will be tough to make due to my limited availability. While removing the old frameworks is not breaking, moving them to `darwin-aliases.nix` will turn their usage in nixpkgs into an eval error.
