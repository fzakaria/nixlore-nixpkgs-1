From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensnitch{,-ui,ebpf}: is very broken
Date: Mon, 25 Aug 2025 16:14:20 +0000
Message-ID: <419093.c3220890074@nixpkgs.nixlore.dev>
In-Reply-To: <419093@nixpkgs.nixlore.dev>
References: <419093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419093#issuecomment-3220890074
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also https://github.com/evilsocket/opensnitch/issues/1417 which will become an issue once we bump https://github.com/NixOS/nixpkgs/blob/20075955deac2583bb12f07151c2df830ef346b4/nixos/modules/security/auditd.nix#L152 to use the new default
