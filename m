From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kresd: add kresd-cli wrapper script
Date: Sun, 16 Mar 2025 08:01:58 +0000
Message-ID: <388290.c2727251227@nixpkgs.nixlore.dev>
In-Reply-To: <388290@nixpkgs.nixlore.dev>
References: <388290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388290#issuecomment-2727251227
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I'm sorry for the delay.  Why not, if it works for you.  This is not a long-term thing, as in version 6.x this would better not be exposed and there's a `kresctl` CLI for the typical tasks (and also REST-like API).

Perhaps a nit: lately I've been using `socat - /path/to/socket` instead of nc, as for some reason nc won't exit with ^D.
