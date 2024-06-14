From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinzel: init at 0-unstable-2020-07-22
Date: Fri, 14 Jun 2024 09:33:55 +0000
Message-ID: <318987.c2167640197@nixpkgs.nixlore.dev>
In-Reply-To: <318987@nixpkgs.nixlore.dev>
References: <318987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318987#issuecomment-2167640197
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pluiedev where can I find documentation on nix-update-script what does the argument do? Also the proposed version string does not exist, so I assume that your proposed passthru won't work as expected

nix-update-script is a wrapper around https://github.com/Mic92/nix-update, and all the arguments are documented there. `--version=branch` actually means 'latest commit of default branch', so it should work as intended
