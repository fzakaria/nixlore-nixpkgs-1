From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] quodlibet: clean up, alternative fix for Python 3.12
Date: Sun, 14 Jul 2024 10:34:25 +0000
Message-ID: <326924.c2227296816@nixpkgs.nixlore.dev>
In-Reply-To: <326924@nixpkgs.nixlore.dev>
References: <326924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326924#issuecomment-2227296816
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg [was able](https://logs.ofborg.org/?key=nixos/nixpkgs.326924&attempt_id=5f268d86-a2c5-4574-aec5-9364d30c3f6e) to build it, so I would say that's something with your system...

It reaches to the `dbus-daemon` because the tests are run in a virtual X server environment in a DBus session:

https://github.com/NixOS/nixpkgs/blob/0c9abca0832a507d92eef0def4bf9634605d6724/pkgs/applications/audio/quodlibet/default.nix#L175-L183
