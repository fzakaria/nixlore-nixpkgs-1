From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: add pinned devshell
Date: Sat, 10 Aug 2024 22:53:58 +0000
Message-ID: <333582.c2282305090@nixpkgs.nixlore.dev>
In-Reply-To: <333582@nixpkgs.nixlore.dev>
References: <333582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333582#issuecomment-2282305090
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would notably be really annoying with direnv 😅

Isn't `direnv` doing something similar already?

> But I don't see any reason for not also providing a flake `devShell` for people with fast and spacious disks :P

That's the trade-off as of today, maybe this will change in the future.
