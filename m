From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.matrix-appservice-irc: systemd hardening breaks ExecStartPre script
Date: Fri, 15 Dec 2023 00:20:03 +0000
Message-ID: <273929.c1857068068@nixpkgs.nixlore.dev>
In-Reply-To: <273929@nixpkgs.nixlore.dev>
References: <273929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273929#issuecomment-1857068068
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please check `systemctl show -P SystemCallFilter matrix-appservice-irc` on the machine where this breaks.
