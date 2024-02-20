From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_=5F1password-gui-beta:_8.10.26-1_=E2=86=92_8.10?= =?utf-8?q?.26-38?=
Date: Tue, 20 Feb 2024 21:17:29 +0000
Message-ID: <290226.c1955112697@nixpkgs.nixlore.dev>
In-Reply-To: <290226@nixpkgs.nixlore.dev>
References: <290226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290226#issuecomment-1955112697
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, searching the forums, there seem to be a lot of complaints about Wayland support being broken still under a variety of configurations, so it's probably not worth bringing back the same mechanism as the rest of electron has.

If it works for you I recommend you an overlay, but I don't think it's a good idea to do it in nixpkgs as we can't really do something then rollback on bigger issues...
