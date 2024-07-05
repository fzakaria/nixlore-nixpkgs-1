From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.2.8 -> 1.4.0
Date: Fri, 05 Jul 2024 11:39:19 +0000
Message-ID: <324323.c2210722329@nixpkgs.nixlore.dev>
In-Reply-To: <324323@nixpkgs.nixlore.dev>
References: <324323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324323#issuecomment-2210722329
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is `BORG_EXIT_CODES=modern` helpful for the NixOS module?

https://github.com/borgbackup/borg/blob/1.4.0/docs/internals/frontends.rst#message-ids
https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#SuccessExitStatus=

SuccessExitStatus=100 (FileChangedWarning)
