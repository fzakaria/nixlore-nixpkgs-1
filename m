From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: optimize evaluation of appBuildDeps
Date: Sun, 25 May 2025 12:47:11 +0000
Message-ID: <410782.c2907806387@nixpkgs.nixlore.dev>
In-Reply-To: <410782@nixpkgs.nixlore.dev>
References: <410782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410782#issuecomment-2907806387
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`NIX_SHOW_STATS=1` also shows a substantial [evaluation performance uplift](https://github.com/NixOS/nixpkgs/actions/runs/15261445141?pr=410782). This shaves off ~150MiB of memory usage and we are doing 20% less list concatenations.
