From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mesonEmulatorHook:_don=E2=80=99t_use_`lib.escap?= =?utf-8?q?eShellArg`?=
Date: Fri, 23 Aug 2024 23:38:25 +0000
Message-ID: <336890.c2307928007@nixpkgs.nixlore.dev>
In-Reply-To: <336890@nixpkgs.nixlore.dev>
References: <336890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336890#issuecomment-2307928007
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the current version should be correct in all cases. Probably. Maybe not if you put a newline in there or something.

And yes, clearly we generate these Meson `.conf` files enough that we should be doing it in a structured fashion. But this patch should make things strictly better than before.
