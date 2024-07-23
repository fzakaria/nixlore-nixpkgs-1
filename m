From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] less: 643 -> 661
Date: Tue, 23 Jul 2024 14:39:22 +0000
Message-ID: <328985.r2194195399@nixpkgs.nixlore.dev>
In-Reply-To: <328985@nixpkgs.nixlore.dev>
References: <328985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328985#pullrequestreview-2194195399
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build fails for me with

```
setting SOURCE_DATE_EPOCH to timestamp 1719681380 of file less-661/configure
Running phase: patchPhase
applying patch /nix/store/6ndimq5c7fjp7lk3hhgwhzlgx2fp5bw5-sec-issue-newline-path.patch
patching file filename.c
Hunk #1 succeeded at 141 with fuzz 1 (offset 8 lines).
Hunk #2 FAILED at 173.
Hunk #3 FAILED at 202.
2 out of 3 hunks FAILED -- saving rejects to file filename.c.rej
```
