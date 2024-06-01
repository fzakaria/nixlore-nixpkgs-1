From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: add alternateEditor option
Date: Sat, 01 Jun 2024 03:08:57 +0000
Message-ID: <316230.c2143258137@nixpkgs.nixlore.dev>
In-Reply-To: <316230@nixpkgs.nixlore.dev>
References: <316230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316230#issuecomment-2143258137
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this weird `emacseditor` script created a GUI client, when no arguments were provided, or a TUI one, when there was at least one arg (like `$EDITOR /tmp/crontab-2183912`)

It seems it is necessary to not have any existing GUI frame to reproduce your second case.  If so, one workaround for you is to keep at least one GUI frame always open.
