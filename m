From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loopwm: init at 1.0.0
Date: Sun, 23 Jun 2024 15:16:03 +0000
Message-ID: <321219.r2134296980@nixpkgs.nixlore.dev>
In-Reply-To: <321219@nixpkgs.nixlore.dev>
References: <321219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321219#pullrequestreview-2134296980
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installed application fails to launch with

https://github.com/NixOS/nixpkgs/assets/16507/3ae296f7-b92c-4fe3-9d6d-17f9d5fff660

What could be the cause of that? This is how I built the package from this PR:
```
/usr/bin/env NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 \
nix build --impure github:NixOS/nixpkgs/pull/321219/merge#loopwm
open result/Applications/Loop.app
```
