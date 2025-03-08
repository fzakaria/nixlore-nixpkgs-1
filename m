From: "reivilibre" <reivilibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/coturn: boot-time race causes late-initialised network interfaces to not be usable
Date: Sat, 08 Mar 2025 16:30:54 +0000
Message-ID: <388235.c2708381885@nixpkgs.nixlore.dev>
In-Reply-To: <388235@nixpkgs.nixlore.dev>
References: <388235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388235#issuecomment-2708381885
X-GitHub-Login: reivilibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like using `systemd-networkd` solves the problem, indeed.

A little suboptimal given it's not the default network stack. Not sure what is best to do about it, though.
