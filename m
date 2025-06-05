From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_uv_0.7.9_=E2=86=92_0.7.11?=
Date: Thu, 05 Jun 2025 07:41:01 +0000
Message-ID: <414053.c2943099752@nixpkgs.nixlore.dev>
In-Reply-To: <414053@nixpkgs.nixlore.dev>
References: <414053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414053#issuecomment-2943099752
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have opened #414159 to bump `uv` from 0.7.10 to 0.7.11.
Usually, regular package updates are not systematically backported to the stable branch.
Hence, I expect `uv` to stay at version `0.7.4` on `nixos-25.05`.
If you wish to use the latest version, you might have to switch to an unstable channel, or to use an overlay.
