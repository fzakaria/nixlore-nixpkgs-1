From: "eyeinsky" <eyeinsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_keybase/kbfs/keybase-gui_6.2.3_=E2=86=92_6.?= =?utf-8?q?2.4?=
Date: Tue, 02 Jan 2024 19:43:56 +0000
Message-ID: <278277.c1874467925@nixpkgs.nixlore.dev>
In-Reply-To: <278277@nixpkgs.nixlore.dev>
References: <278277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278277#issuecomment-1874467925
X-GitHub-Login: eyeinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's already on master since yesterday https://github.com/NixOS/nixpkgs/pull/278033.

If I'm not mistaken, [kbfs](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/tools/security/keybase/kbfs.nix#L6) would already be fixed by the above. But [keybase-gui](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/tools/security/keybase/gui.nix#L16) apparently downloads a binary off of AWS.
