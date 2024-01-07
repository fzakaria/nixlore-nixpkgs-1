From: "239" <239@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_keybase/kbfs/keybase-gui_6.2.3_=E2=86=92_6.?= =?utf-8?q?2.4?=
Date: Sun, 07 Jan 2024 15:56:25 +0000
Message-ID: <278277.c1880096945@nixpkgs.nixlore.dev>
In-Reply-To: <278277@nixpkgs.nixlore.dev>
References: <278277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278277#issuecomment-1880096945
X-GitHub-Login: 239
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is even relevant, but `fusermount -V` gives `fusermount version: 2.9.9` and [libfuse 2.9.9](https://github.com/libfuse/libfuse/releases/tag/fuse-2.9.9) is a bit outdated (#150502). However, I haven't checked whether **libfuse 3** makes any difference.
