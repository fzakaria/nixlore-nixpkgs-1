From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/restic: Run prune and check in separate systemd services
Date: Sat, 12 Jul 2025 17:16:01 +0000
Message-ID: <412106.c3065885938@nixpkgs.nixlore.dev>
In-Reply-To: <412106@nixpkgs.nixlore.dev>
References: <412106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412106#issuecomment-3065885938
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I did for now is create two services.restic.backups instances and have one with backup+prune and one with only check (and different timerConfig to avoid locks). It works, but it's not pretty at all and I would still like to have a proper solution for this.
