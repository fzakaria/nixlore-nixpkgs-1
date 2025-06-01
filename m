From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/manual-nixpkgs: build nixpkgs on staging and stable branches
Date: Sun, 01 Jun 2025 13:47:30 +0000
Message-ID: <412102.c2927253370@nixpkgs.nixlore.dev>
In-Reply-To: <412102@nixpkgs.nixlore.dev>
References: <412102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412102#issuecomment-2927253370
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this has broken the nixpkgs manual (CI workflow only!) on release-24.11: https://github.com/NixOS/nixpkgs/actions/runs/15375658157/job/43260060038?pr=412946

I found this related PR #371901. A backport of that should fix it.
