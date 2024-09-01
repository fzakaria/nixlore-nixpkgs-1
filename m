From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Sun, 01 Sep 2024 06:46:03 +0000
Message-ID: <310474.c2323196617@nixpkgs.nixlore.dev>
In-Reply-To: <310474@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#issuecomment-2323196617
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gador Thanks for your working. Mention that we should add a release note entry for the new module.

Yes, please do.

Also, I'm getting the following error (`journalctl -xeu todeskd.service`):
`/opt/todesk/bin/ToDesk_service: error while loading shared libraries: libva.so.2: cannot open shared object file: No such file or directory`
