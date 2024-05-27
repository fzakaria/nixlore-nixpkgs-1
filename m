From: "Herschenglime" <Herschenglime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gnome.pomodoro_0.24.1_=E2=86=92_0.25.1?=
Date: Mon, 27 May 2024 04:03:46 +0000
Message-ID: <314999.c2132600850@nixpkgs.nixlore.dev>
In-Reply-To: <314999@nixpkgs.nixlore.dev>
References: <314999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314999#issuecomment-2132600850
X-GitHub-Login: Herschenglime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does indeed seem like the meson-post-install.sh script was removed in this commit: 
https://github.com/gnome-pomodoro/gnome-pomodoro/commit/ce4b085006dda342db9a563302f8ffdafb569f95

I'll try to modify the patch accordingly so it doesn't try to edit a non-existent file and make a PR if it works. If it doesn't though, I think I'd need some guidance as I'm not entirely sure of the reasons behind the changes in the patch.
