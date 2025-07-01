From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_uim_1.8.9-unstable-2024-12-09_=E2=86=92_1.9?= =?utf-8?q?.6?=
Date: Tue, 01 Jul 2025 13:39:22 +0000
Message-ID: <417141.c3024071881@nixpkgs.nixlore.dev>
In-Reply-To: <417141@nixpkgs.nixlore.dev>
References: <417141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417141#issuecomment-3024071881
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With Plasma 6 + Wayland, uim seems to prevent `remmina` and `code` to start. It worked at 24.11 but not 25.05 or master.
https://gist.github.com/taku0/63656c79b6e766c5b692dc44adcb5d68

If we cannot fix those problems, maybe we should mark `broken = true`.
