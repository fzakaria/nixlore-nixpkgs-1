From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-01-06
Date: Mon, 13 Jan 2025 13:35:33 +0000
Message-ID: <371501.c2587122914@nixpkgs.nixlore.dev>
In-Reply-To: <371501@nixpkgs.nixlore.dev>
References: <371501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371501#issuecomment-2587122914
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried building my home-manager with commit [e022056](https://github.com/NixOS/nixpkgs/commit/e0220561a9ede80dfdd4ac64f1bad63fd106e90d) config on darwin-aarch64

The build process received signal 9 (SIGKILL), so the machine probably ran out of memory.

Update: builds fine for me on aarch64-darwin.
