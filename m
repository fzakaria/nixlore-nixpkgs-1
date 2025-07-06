From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: improve and harden systemd unit
Date: Sun, 06 Jul 2025 00:14:53 +0000
Message-ID: <418722.c3040472943@nixpkgs.nixlore.dev>
In-Reply-To: <418722@nixpkgs.nixlore.dev>
References: <418722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418722#issuecomment-3040472943
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted in #422817.

If you can, please share the details you can. Like `dmesg` audit logs and what lead to the crash in `journalctl -u dovecot2`.
