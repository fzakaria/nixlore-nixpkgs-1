From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.watchdog: 5.0.3 -> 6.0.0
Date: Fri, 10 Oct 2025 21:48:22 +0000
Message-ID: <370643.c3392403390@nixpkgs.nixlore.dev>
In-Reply-To: <370643@nixpkgs.nixlore.dev>
References: <370643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370643#issuecomment-3392403390
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't run nix in single user mode. Export `NIX_REMOTE=daemon` to pass them through the daemon that commonly has a higher ulimit.
