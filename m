From: "Spiker985" <Spiker985@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] megasync: 4.9.1.0 -> 5.6.1.0
Date: Mon, 16 Dec 2024 05:32:38 +0000
Message-ID: <352162.c2544634548@nixpkgs.nixlore.dev>
In-Reply-To: <352162@nixpkgs.nixlore.dev>
References: <352162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352162#issuecomment-2544634548
X-GitHub-Login: Spiker985
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that `legacyPackages.x86_64-linux.xorg.xrdb` is required in order to use Megasync 4.9.1+

Attempting to run `megasync --version` in a terminal results in:
```
Avoiding wayland
Error for "xrdb -query" command: "/run/current-system/sw/bin/bash: line 1: xrdb: command not found\n"
MEGAsync v4.9.1 (4aea5a1)
