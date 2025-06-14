From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freecad: remove qt5 and explicit wayland builds
Date: Sat, 14 Jun 2025 20:58:59 +0000
Message-ID: <416741.c2973216287@nixpkgs.nixlore.dev>
In-Reply-To: <416741@nixpkgs.nixlore.dev>
References: <416741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416741#issuecomment-2973216287
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The python wrapper usually also adds the `/bin` folders to `PATH`, are any of the pytohn dep entrypoints needed by freecad?

The python wrapper wasn't even used before i think - even before it was just `--prefix PYTHONPATH : "$PYTHONPATH"` in the Qt wrapper, no explicit python wrapper statements. The environment should be basically the same. And i am still setting python path, just using nix instead of bash to do it (and avoiding double wrapping in the process)
