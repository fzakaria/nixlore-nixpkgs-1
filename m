From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_icewm:_`/etc/icewm/menu`_doesn=E2=80=99t_add_to_the_IceWM_m?= =?utf-8?q?enu?=
Date: Sat, 01 Mar 2025 16:15:31 +0000
Message-ID: <385959.c2692301488@nixpkgs.nixlore.dev>
In-Reply-To: <385959@nixpkgs.nixlore.dev>
References: <385959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385959#issuecomment-2692301488
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Jayman2000 , thanks for the easily reproducible report!  As I use IceWM only occasionally, I probably cannot help much.  However, I narrowed down the cause of your problem and wrote my finding down in a bug report for the IceWM project: https://github.com/bbidulock/icewm/issues/794 .  If my suspicion is correct, defining a dummy icon (like `icon = "-";` in the nix file) might act as a workaround.

For the record: IceWM published [version 3.7.1](https://github.com/ice-wm/icewm/releases/tag/3.7.1) two days ago, which still suffers from the bug you observed.
