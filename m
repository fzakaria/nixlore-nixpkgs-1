From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking-interfaces: fix rootless ping
Date: Mon, 11 Dec 2023 12:38:52 +0000
Message-ID: <273510.c1849999140@nixpkgs.nixlore.dev>
In-Reply-To: <273510@nixpkgs.nixlore.dev>
References: <273510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273510#issuecomment-1849999140
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  The systemd defaults file has a lot of stuff that has nothing to do with coredumps. Wouldn't it be the better fix to apply that unconditionally?

Probably, but that's another issue. I also don't know what most of [those settings](https://github.com/systemd/systemd/blob/main/sysctl.d/50-default.conf) do.
