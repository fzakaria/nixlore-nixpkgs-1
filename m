From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Sat, 26 Apr 2025 10:19:57 +0000
Message-ID: <392804.c2832015769@nixpkgs.nixlore.dev>
In-Reply-To: <392804@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#issuecomment-2832015769
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> two more conflicts, and github won't show me.. could someone help?

Rebases and merges fine locally, looks like GH is throwing a fit

try this (needs upstream remote)

```bash
git fetch --all
git rebase upstream/master
```
