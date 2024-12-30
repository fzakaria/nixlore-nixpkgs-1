From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: fix darwin build
Date: Mon, 30 Dec 2024 19:54:13 +0000
Message-ID: <369253.c2565863023@nixpkgs.nixlore.dev>
In-Reply-To: <369253@nixpkgs.nixlore.dev>
References: <369253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369253#issuecomment-2565863023
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPD: I can confirm that the Abort issue is reproducible if run with `--option sandbox relaxed` on my machine. Paths forward: a) disable sandbox for darwin; b) remove check for darwin; c) fix `firefox --version` executed in sandbox. (The last option probably means an upstream patch.)

Regardless, I don't think the sandbox issue is related to this PR.
