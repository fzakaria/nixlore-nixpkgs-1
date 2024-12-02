From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] psst: add darwin support; unstable-2024-10-24 -> 0-unstable-2025-02-22
Date: Mon, 02 Dec 2024 08:56:25 +0000
Message-ID: <359804.c2510929730@nixpkgs.nixlore.dev>
In-Reply-To: <359804@nixpkgs.nixlore.dev>
References: <359804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359804#issuecomment-2510929730
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried updating it: `nix-shell maintainers/scripts/update.nix --argstr package psst` and yes, cargoHash was not updated with `update.sh`.
So instead, we can use `nix-update-script` which works.
