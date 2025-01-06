From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: Fix ak script for systemd units
Date: Mon, 06 Jan 2025 09:44:08 +0000
Message-ID: <369445.c2572740511@nixpkgs.nixlore.dev>
In-Reply-To: <369445@nixpkgs.nixlore.dev>
References: <369445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369445#issuecomment-2572740511
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leona-ya would it be possible to merge this? The authentik update to 2024.12.1 that is now in release 24.11 does not work in non-tty environments like systemd units without this
