From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_=5F1password-gui-beta:_8.10.26-1_=E2=86=92_8.10?= =?utf-8?q?.26-38?=
Date: Tue, 20 Feb 2024 17:40:13 +0000
Message-ID: <290226.c1954719254@nixpkgs.nixlore.dev>
In-Reply-To: <290226@nixpkgs.nixlore.dev>
References: <290226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290226#issuecomment-1954719254
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be tempted to reenable Wayland support, as I've not had crashes happen since 8.10.24, but I don't believe 1p has said anything about fixing this so this might be entirely unintentional and could break again.

Actually, searching the forums, there seem to be a lot of complaints about Wayland support being broken still under a variety of configurations, so it's probably not worth bringing back the same mechanism as the rest of electron has.
