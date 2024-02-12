From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] libgit2: drop all old versions
Date: Mon, 12 Feb 2024 22:25:16 +0000
Message-ID: <288149.c1939710387@nixpkgs.nixlore.dev>
In-Reply-To: <288149@nixpkgs.nixlore.dev>
References: <288149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288149#issuecomment-1939710387
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only here:

```
./pkgs/applications/misc/terminal-typeracer/default.nix:  LIBGIT2_NO_VENDOR = 1;
./pkgs/applications/version-management/gex/default.nix:  LIBGIT2_NO_VENDOR = 1;
```
