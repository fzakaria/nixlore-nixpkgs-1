From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: add pinned devshell
Date: Sat, 10 Aug 2024 22:51:14 +0000
Message-ID: <333582.r2231713691@nixpkgs.nixlore.dev>
In-Reply-To: <333582@nixpkgs.nixlore.dev>
References: <333582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333582#pullrequestreview-2231713691
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Note that https://github.com/NixOS/nixpkgs/blob/6564ac0e411226493604200843f77df8f6dad6cd/shell.nix#L3-L6

This would notably be really annoying with direnv :sweat_smile:

But I don't see any reason for not also providing a flake `devShell` for people with fast and spacious disks :P

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
