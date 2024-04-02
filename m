From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid top-level `with ...;` in `nixos/doc/`
Date: Tue, 02 Apr 2024 16:13:18 +0000
Message-ID: <299650.c2032477142@nixpkgs.nixlore.dev>
In-Reply-To: <299650@nixpkgs.nixlore.dev>
References: <299650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299650#issuecomment-2032477142
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Spot the bug with drvPath = guard drvPath; though. Never evaled, and under a global with, it's not an error.

Damn nice one!
