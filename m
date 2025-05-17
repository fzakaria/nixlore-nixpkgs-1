From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: no systemd-journald-audit on containers
Date: Sat, 17 May 2025 14:45:45 +0000
Message-ID: <407996.c2888435927@nixpkgs.nixlore.dev>
In-Reply-To: <407996@nixpkgs.nixlore.dev>
References: <407996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407996#issuecomment-2888435927
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of https://github.com/NixOS/nixpkgs/pull/407696  with the same comment. I'd prefer we always include all the units. As the units themselves already have `Condition` to disable them in containers.
