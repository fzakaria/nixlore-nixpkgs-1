From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/activation: improve preSwitchChecks
Date: Thu, 23 Jan 2025 14:53:25 +0000
Message-ID: <375961.c2610022187@nixpkgs.nixlore.dev>
In-Reply-To: <375961@nixpkgs.nixlore.dev>
References: <375961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375961#issuecomment-2610022187
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added another commit to make sure that we only output on stderr, since nixos-rebuild is very careful about only outputting the actual store path that was built on stdout and all other output on stderr, which wasn't the case anymore when anyone does `echo` in a pre-switch check.
