From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_boot/activation:_move_/run/booted-system_creati?= =?utf-8?q?on_into_actiovation_sc=E2=80=A6?=
Date: Sun, 10 Dec 2023 03:00:58 +0000
Message-ID: <265866.c1848841968@nixpkgs.nixlore.dev>
In-Reply-To: <265866@nixpkgs.nixlore.dev>
References: <265866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265866#issuecomment-1848841968
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The best alternative is to keep it as is.
Setting the symlink is a responsibility of stage 2, and not the activation script.
WSL is a stage 2, among other things, so it must implement this.
I suppose you could refactor stage 2 into a library + program?
