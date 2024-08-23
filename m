From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mesonEmulatorHook:_don=E2=80=99t_use_`lib.escap?= =?utf-8?q?eShellArg`?=
Date: Fri, 23 Aug 2024 23:34:28 +0000
Message-ID: <336890.c2307925604@nixpkgs.nixlore.dev>
In-Reply-To: <336890@nixpkgs.nixlore.dev>
References: <336890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336890#issuecomment-2307925604
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should use `lib.escape` directly? Just to escape single quotes.
