From: "jjramsey" <jjramsey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pydbus: Broken, complains "cannot import name Gio, introspection typelib not found" on import
Date: Sun, 29 Jun 2025 14:58:04 +0000
Message-ID: <420899.c3016768444@nixpkgs.nixlore.dev>
In-Reply-To: <420899@nixpkgs.nixlore.dev>
References: <420899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420899#issuecomment-3016768444
X-GitHub-Login: jjramsey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's an environment issue. If I run Python with `GI_TYPELIB_PATH=/nix/store/bkpj51fz88rbyjd60i6lrp0xdax1b24g-glib-2.84.1/lib/girepository-1.0`, `pydbus` does work. Obviously, that's a hack, but it shows where the issue is.
