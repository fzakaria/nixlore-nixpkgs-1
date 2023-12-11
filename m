From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking-interfaces: fix rootless ping
Date: Mon, 11 Dec 2023 12:37:24 +0000
Message-ID: <273510.c1849996910@nixpkgs.nixlore.dev>
In-Reply-To: <273510@nixpkgs.nixlore.dev>
References: <273510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273510#issuecomment-1849996910
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The systemd defaults file has a lot of stuff that has nothing to do with coredumps. Wouldn't it be the better fix to apply that unconditionally?

I think it may be good to at least evaluate those defaults, since we ran into things like this before. Given that we need a fix for 23.11, I think we should stick with the minimal solution in here.
