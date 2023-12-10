From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_boot/activation:_move_/run/booted-system_creati?= =?utf-8?q?on_into_actiovation_sc=E2=80=A6?=
Date: Sun, 10 Dec 2023 04:09:31 +0000
Message-ID: <265866.c1848852124@nixpkgs.nixlore.dev>
In-Reply-To: <265866@nixpkgs.nixlore.dev>
References: <265866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265866#issuecomment-1848852124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Setting the symlink is a responsibility of stage 2, and not the activation script.

Why though? Shouldn't we do as much as late as possible to have the full environment already?

---

Yeah, having some library around those things would allow us to activate what we need without needing to copy paste things.
