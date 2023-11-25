From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python/hooks: use python.pythonVersion in catchConflicts to support other Pythons
Date: Sat, 25 Nov 2023 11:56:50 +0000
Message-ID: <269862.c1826290733@nixpkgs.nixlore.dev>
In-Reply-To: <269862@nixpkgs.nixlore.dev>
References: <269862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269862#issuecomment-1826290733
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debugged together at the ZHF Hackathon. cc @mweinelt since this is a "regression" from your recent commit.

Fixes `nix-build -A pypy3` (among others).
