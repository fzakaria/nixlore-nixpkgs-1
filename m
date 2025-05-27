From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_swww_0.9.5_=E2=86=92_0.10.0?=
Date: Tue, 27 May 2025 12:02:37 +0000
Message-ID: <411335.c2912255221@nixpkgs.nixlore.dev>
In-Reply-To: <411335@nixpkgs.nixlore.dev>
References: <411335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411335#issuecomment-2912255221
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't build at the moment as it looks for `wayland.xml` in the `pkgs.wayland`, which was moved to `pkgs.wayland-scanner` in https://github.com/NixOS/nixpkgs/commit/921bd99f8de553bd45be0ed298619589f2b7fee4

A workaround has been proposed in https://github.com/LGFae/swww/pull/428 (not sure if that should be applied in nixpkgs as well)

I've reported the issue upstream in [waybackend](https://codeberg.org/LGFae/waybackend/issues/2) as well.
