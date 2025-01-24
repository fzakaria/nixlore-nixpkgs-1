From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goneovim: init at v0.6.11
Date: Fri, 24 Jan 2025 10:24:54 +0000
Message-ID: <370644.c2612181832@nixpkgs.nixlore.dev>
In-Reply-To: <370644@nixpkgs.nixlore.dev>
References: <370644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370644#issuecomment-2612181832
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a wild guess, but if you look at the upstream README's build instructions, that states to run `make qt_bindings`. That recipe in the Makefile does, among other things, invoke a certain `qtsetup` command, which seems to come from a go dependency (probably `github.com/akiyosi/qt`). Could we be missing something that does?
