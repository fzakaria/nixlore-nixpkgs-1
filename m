From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: by-name checks do not show the command needed to reproduce locally
Date: Sat, 11 Nov 2023 23:37:48 +0000
Message-ID: <266931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266931
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The by-name checks need to emit a series of command invocations which are sufficient to reproduce exactly what github is doing, locally, **outside of github**.

Right now the by-name checks aren't written in bash or nixpkgs; they're written in github.

Working on a fix.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266931
