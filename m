From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acpid: add systemd service hardening
Date: Thu, 30 Jan 2025 10:37:39 +0000
Message-ID: <377786.c2624117975@nixpkgs.nixlore.dev>
In-Reply-To: <377786@nixpkgs.nixlore.dev>
References: <377786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377786#issuecomment-2624117975
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Todo: set `RestrictNamespaces = true;` instead, that is the clean way after rereading https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RestrictNamespaces=~~
Done
