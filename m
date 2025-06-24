From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Tue, 24 Jun 2025 22:59:17 +0000
Message-ID: <313013.c3002101206@nixpkgs.nixlore.dev>
In-Reply-To: <313013@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#issuecomment-3002101206
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only other thing is that I rebase on master, so there may be a divergence between your system's libraries and the shell's. If this still happens when you backup and clear  `~/.config/Zelda64Recompiled` then there's probably something with your config. Can you gist the coredump?
