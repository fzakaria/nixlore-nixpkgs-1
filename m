From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboxPlugins.netbox-diode: init at 1.19.2
Date: Mon, 07 Dec 2026 17:06:48 +0000
Message-ID: <374361.c7489787695@nixpkgs.nixlore.dev>
In-Reply-To: <374361@nixpkgs.nixlore.dev>
References: <374361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374361#issuecomment-7489787695
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As long as we can test it with a diode service (running on debian, docker or whatever) and it's working, I think it's not a strict requirement to package diode for nix. Sure we cannot implement a nixos-test, but that is ok for now.

Well we might implement a rudimentary test to check for plugin to load correctly (as I did with [vcenter](https://github.com/NixOS/nixpkgs/pull/596159/changes/d990d133a2d984a1a6cf590d3667e8ad60676ffc)). I think it's better than nothing and it's a good starting point. Anyway, that can be done later.

LGTM, seems to be working but I'd bump to `1.19.2`.
