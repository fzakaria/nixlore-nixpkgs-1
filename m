From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_keybase/kbfs/keybase-gui_6.2.3_=E2=86=92_6.?= =?utf-8?q?2.4?=
Date: Sat, 17 Feb 2024 21:32:45 +0000
Message-ID: <278277.c1950370041@nixpkgs.nixlore.dev>
In-Reply-To: <278277@nixpkgs.nixlore.dev>
References: <278277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278277#issuecomment-1950370041
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, it's different between `nixpkgs` and `home-manager` for some reason :thinking:
* https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/network-filesystems/kbfs.nix#L82
* https://github.com/nix-community/home-manager/blob/release-23.11/modules/services/kbfs.nix#L55
