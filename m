From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi-daemon: set up sandboxing
Date: Thu, 24 Oct 2024 13:05:02 +0000
Message-ID: <348406.c2435243992@nixpkgs.nixlore.dev>
In-Reply-To: <348406@nixpkgs.nixlore.dev>
References: <348406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348406#issuecomment-2435243992
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I typoed the `@chown` group by missing the leading `@`.

And I didn't know systemd couldn't deal with AF_UNSPEC, but fine. Removed.
